From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] abduco: add bug/feature patches, add mirror
Date: Sat, 10 Feb 2024 13:33:33 +0000
Message-ID: <286124.rc1485111235@nixpkgs.nixlore.dev>
In-Reply-To: <286124.patch.f0ccbfb33109@nixpkgs.nixlore.dev>
References: <286124@nixpkgs.nixlore.dev> <286124.patch.f0ccbfb33109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286124#discussion_r1485111235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/abduco/default.nix b/pkgs/tools/misc/abduco/default.nix
> @@ -17,8 +23,34 @@ stdenv.mkDerivation rec {
>    installFlags = [ "install-completion" ];
>    CFLAGS = lib.optionalString stdenv.isDarwin "-D_DARWIN_C_SOURCE";
>  
> +  patches = [
> +    # https://github.com/martanne/abduco/pull/22
> +    (fetchpatch {
> +      name = "use-XDG-directory-scheme-by-default";
> +      url = "https://github.com/${owner}/${name}/commit/0e9a00312ac9777edcb169122144762e3611287b.patch";

Please do not substitute the download URLs. That makes it harder to search for them and is unecessary
