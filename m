From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: Fix compilation to 32-bit ARM with clang in downstream packages
Date: Mon, 20 Jan 2025 16:05:39 +0000
Message-ID: <375322.rc1922615990@nixpkgs.nixlore.dev>
In-Reply-To: <375322.rc1922563121@nixpkgs.nixlore.dev>
References: <375322@nixpkgs.nixlore.dev> <375322.rc1922563121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375322#discussion_r1922615990
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -289,6 +289,20 @@ stdenv.mkDerivation {
>        EOF
>      '';
>  
> +  # Fix compilation to 32-bit ARM with clang in downstream packages
> +  # https://github.com/ned14/outcome/pull/308
> +  # https://github.com/boostorg/json/pull/1064
> +  postPatch = lib.optionalString (lib.versionAtLeast version "1.87") ''

Yes, that would be `(lib.versionOlder version "1.88")`. If the patch applies to all previous versions.
