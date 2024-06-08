From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Sat, 08 Jun 2024 21:55:37 +0000
Message-ID: <317737.rc1632118595@nixpkgs.nixlore.dev>
In-Reply-To: <317737.rc1631812938@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.rc1631812938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1632118595
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/souploader.diff b/pkgs/development/libraries/gstreamer/good/souploader.diff
> @@ -1,8 +1,83 @@
> [...]
> +
> +-#ifdef HAVE_RTLD_NOLOAD
> ++#if defined(__APPLE__)
> ++  {
> ++    /* Use Darwin’s dyld APIs to check the loaded images for one that matches
> ++     * since `dlopen` won’t find a match with just a bare soname. */
> ++    for (uint32_t idx = 0, count = _dyld_image_count(); idx < count; ++idx) {
> ++      const gchar* image_path = _dyld_get_image_name(idx);

i thought i was mixing up scanning vs loading and i'd need to look at the code, thus the edit. the reason to check for null is just because the number of loaded objects can decrease even if gstreamer objects only increase.

if protecting against the race when the libsoup module gets unloaded we're not going to be able to avoid the case where we are reading the image path string and the page it is on gets unmapped and we segfault but could limit the damage from reading a garbage string. we also can't do anything if a different libsoup gets loaded after the detection code and before the final g_module_open call.

a couple of minor modifications with your current approach will protect against loading a bad module.

1. perform the strdup before the basename / strcmp. this way the path name will not change from under us
2. if the name matches do a `dlopen(image_path, RTLD_NOW | RTLD_NOLOAD)` to verify that the path we got points to a loaded object -- this mainly is to protect against somehow getting a path that looks like `/evil/location/libsoup-2.4.1.dylib`.
3. maybe rather than using strdup do a malloc / strlcpy so if we are reading garbage we don't end up allocating way too much -- this is somewhat paranoid.

this is my hacked version. it uses memcmp rather than basename just cause of testcode not using glib but should get the gist.

somewhat-resiliant-dlopen
```c
bool
somewhat_resilant_thing(void)
{
    _Static_assert(sizeof LIBSOUP_3_SONAME > sizeof(char *), "LIBSOUP_3_SONAME is not a char[]");
    _Static_assert(sizeof LIBSOUP_2_SONAME > sizeof(char *), "LIBSOUP_2_SONAME is not a char[]");

    Dl_info info = { 0 };
    char *image_path = NULL;
    libsoup_sonames[0] = /* "@nixLibSoup3Path@/" */ LIBSOUP_3_SONAME;
    libsoup_sonames[1] = LIBSOUP_2_SONAME;

    if (dladdr(dlsym(RTLD_DEFAULT, "soup_get_major_version"), &info) && info.dli_fname != NULL) {
        // excessively large path
        const size_t bufSize = 4096;
        image_path = malloc(bufSize);
        if (image_path == NULL) {
            return false;
        }
        // copy path (could segfault if info.dli_fname ends up getting unmapped
        strlcpy(image_path, info.dli_fname, bufSize);

        const struct {
            const char * const name;
            const size_t size;
        } libs[] = {
            { LIBSOUP_3_SONAME, sizeof LIBSOUP_3_SONAME },
            { LIBSOUP_2_SONAME, sizeof LIBSOUP_2_SONAME },
        };

        for (size_t i = 0; i < sizeof libs / sizeof *libs; i++) {
            // can switch to basename / strcmp here rather than using sizes and memcmp
            const char * const end = strchr(image_path, '\0');
            const size_t pathSize  = end - image_path;
            if (pathSize >= libs[i].size
                && memcmp(end - (libs[i].size - 1), libs[i].name, libs[i].size) == 0) {
                //  ok. now that basename(inage_path) == LIBSOUP_X_SONAME
                // verify the image is still loaded to verify it is valid
                // and doesn't point somewhere evil and contains the key symbol
                void *hndl = dlopen(image_path, RTLD_NOW | RTLD_NOLOAD);
                if (hndl != NULL && dlsym(hndl, "soup_get_major_version") != NULL) {
                    libsoup_sonames[0] = image_path;
                }
                if (hndl != NULL) {
                    dlclose(hndl);
                }
                break;
            }
        }
    }
    printf("soname 0 = %s\n", libsoup_sonames[0]);
    printf("soname 1 = %s\n", libsoup_sonames[1]);
    free(image_path);
    return true;
}
```
