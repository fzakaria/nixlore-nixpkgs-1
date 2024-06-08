From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Sat, 08 Jun 2024 01:01:14 +0000
Message-ID: <317737.rc1631800923@nixpkgs.nixlore.dev>
In-Reply-To: <317737.rc1630569660@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.rc1630569660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1631800923
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/souploader.diff b/pkgs/development/libraries/gstreamer/good/souploader.diff
> @@ -1,13 +1,164 @@
> [...]
> +      * If so use that. Otherwise we will try to load our own version to use preferring 3. */
> + 
> +-    if ((handle = dlopen (LIBSOUP_3_SONAME, RTLD_NOW | RTLD_NOLOAD))) {
> +-      libsoup_sonames[0] = LIBSOUP_3_SONAME;
> +-      GST_DEBUG ("LibSoup 3 found");
> +-    } else if ((handle = dlopen (LIBSOUP_2_SONAME, RTLD_NOW | RTLD_NOLOAD))) {
> +-      libsoup_sonames[0] = LIBSOUP_2_SONAME;
> ++    if ((handle = dlopen ("@nixLibSoup2Path@/" LIBSOUP_2_SONAME, RTLD_NOW | RTLD_NOLOAD))) {

@paparodeo I pushed an update taking a different approach. On Darwin, it uses dyld APIs to check the loaded images for libsoup. If it finds one, it uses that. Otherwise, it defaults to libsoup3 from the store.

Linux should work exactly as it does currently in nixpkgs.
