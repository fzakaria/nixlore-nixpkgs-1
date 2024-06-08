From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Sat, 08 Jun 2024 15:27:52 +0000
Message-ID: <317737.rc1632061338@nixpkgs.nixlore.dev>
In-Reply-To: <317737.rc1631812938@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.rc1631812938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1632061338
X-GitHub-Login: reckenrode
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

https://gitlab.gnome.org/GNOME/glib/-/blob/601b8b45fb4ad5bc4c9f59df883bcd4918f3ecd0/gmodule/gmodule-dl.c#L139

I don’t think that’s right for Darwin. glibc defines `RTLD_LOCAL` as `0x0`, but Darwin defines it as `0x4`.

https://sourceware.org/git/?p=glibc.git;a=blob;f=bits/dlfcn.h;h=dd5bb46a182d93a6d7217cb1e575456b4b64bf70;hb=HEAD#l38
https://github.com/apple-oss-distributions/dyld/blob/d552c40cd1de105f0ec95008e0e0c0972de43456/include/dlfcn.h#L87

According to POSIX, if you don’t specify `RLTD_LOCAL` or `RTLD_GLOBAL`, the behavior is unspecified. On Linux (and FreeBSD), the default is `RTLD_LOCAL`. On Darwin, it’s apparently `RTLD_GLOBAL`.

https://pubs.opengroup.org/onlinepubs/009696799/functions/dlopen.html

I’m testing a glib patch to use `RTLD_LOCAL` explicitly to see if it fits the plugin ordering problem I was still observing.
