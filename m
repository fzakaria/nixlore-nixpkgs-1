From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lixVersions.lix_2_91: init
Date: Tue, 20 Aug 2024 02:31:05 +0000
Message-ID: <334269.rc1722609332@nixpkgs.nixlore.dev>
In-Reply-To: <334269.rc1721371627@nixpkgs.nixlore.dev>
References: <334269@nixpkgs.nixlore.dev> <334269.rc1721371627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334269#discussion_r1722609332
X-GitHub-Login: lf-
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

nope, that's because of the internal-api-docs feature, which we should be able to disable.
