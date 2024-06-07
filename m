From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Fri, 07 Jun 2024 03:43:28 +0000
Message-ID: <317737.rc1630598041@nixpkgs.nixlore.dev>
In-Reply-To: <317737.rc1630569660@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev> <317737.rc1630569660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#discussion_r1630598041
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

Linux doesn’t use the full path for libsoup 2.4. It only uses it for libsoup3, which is duplicating the behavior of https://github.com/NixOS/nixpkgs/pull/276408 (though I wonder if the trailing `/` should be included in the substitution rather than in the patch).
