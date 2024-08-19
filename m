From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Mon, 19 Aug 2024 08:07:14 +0000
Message-ID: <334269.rc1721371627@nixpkgs.nixlore.dev>
In-Reply-To: <334269.patch.c03be88f05cf@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev> <334269.patch.c03be88f05cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#discussion_r1721371627
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -102,32 +96,33 @@ stdenv.mkDerivation {
> [...]
>      ]
> -    ++ lib.optionals (enableDocumentation) [
> +    ++ lib.optionals isLegacyParser [ bison ]
> +    ++ lib.optionals enableDocumentation [
>        (lib.getBin lowdown)
>        mdbook
>        mdbook-linkcheck
> +      doxygen

This should always be in `nativeBuildInputs` as it's always checked for by Meson
