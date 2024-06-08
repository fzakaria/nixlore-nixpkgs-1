From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Sat, 08 Jun 2024 23:36:05 +0000
Message-ID: <317737.rc1632132422@nixpkgs.nixlore.dev>
In-Reply-To: <317737.rc1631812938@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.rc1631812938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1632132422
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

> so libsoup-2.4 is linked in at compile time and isn't loading using g_module_open then

Right. Plugins (and applications) can link directly to libsoup, which loads libsoup’s symbols globally (and even using two-level namespaces doesn’t seem to matter). The `g_find_symbol` check I’m doing is more or less how libsoup does its check. If it fails to detect anything, then libsoup shouldn’t find anything either.
