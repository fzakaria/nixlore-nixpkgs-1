From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Mon, 19 Feb 2024 02:19:51 +0000
Message-ID: <289684.rc1493933881@nixpkgs.nixlore.dev>
In-Reply-To: <289684.rc1493800473@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev> <289684.rc1493800473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#discussion_r1493933881
X-GitHub-Login: wrvsrx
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

Now I use a simpler patch and `CACERT` and `TRANSLATIONS` are no longer needed. `ISOCODE_VERSION` and `ISOCODE_ZIP` is not changed, since it seems calibre itself uses environment variables without prefix, for example, `POPPLER_INC_DIR`.
