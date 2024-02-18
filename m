From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Sun, 18 Feb 2024 16:24:03 +0000
Message-ID: <289684.rc1493800473@nixpkgs.nixlore.dev>
In-Reply-To: <289684.patch.523401af7e65@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev> <289684.patch.523401af7e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#discussion_r1493800473
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -134,20 +179,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ISOCODE_ZIP = "${iso-codes-zip}";
> +    ISOCODE_VERSION = iso-codes-zip.version;
> +    CACERT = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +    TRANSLATIONS = "${translations}";
> +    # this is get from https://code.calibre-ebook.com/ua-popularity
> +    # It's not reproducible, so we have to pack it in repo
> +    # this file can be generated using `python fetch-ua.py`
> +    UA_POPULARITY = "${./ua-popularity.txt}";

Nit: I feel like it would be better to prefix all these new variables with `CALIBRE_BOOTSTRAP_`, e.g. `CALIBRE_BOOTSTRAP_CACERT`. In particular, `CACERT` and `TRANSLATIONS` are very generic variable names, such that I am afraid that they might get misused by other dependencies.

If this is changed, then don't forget to change the patch file as well!
