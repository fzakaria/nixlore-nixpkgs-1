From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Sat, 08 Jun 2024 23:47:00 +0000
Message-ID: <317737.rc1632133495@nixpkgs.nixlore.dev>
In-Reply-To: <317737.rc1631812938@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.rc1631812938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1632133495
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

> I chose `soup_uri_new` as the symbol to check because that’s what libsoup checks.

i think `soup_uri_new` is only in libsoup-2 https://gitlab.freedesktop.org/gstreamer/gstreamer/-/blob/main/subprojects/gst-plugins-good/ext/soup/gstsouploader.c?ref_type=heads#L199 (it is part of versioned symbols). also not detected on libsoup-3 looking at `nm` output.
