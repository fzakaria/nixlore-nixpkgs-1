From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtz: 0.5.3 -> 0.7.0
Date: Mon, 26 Aug 2024 16:47:43 +0000
Message-ID: <337471.rc1731517649@nixpkgs.nixlore.dev>
In-Reply-To: <337471.patch.32ad55e98a2a@nixpkgs.nixlore.dev>
References: <337471@nixpkgs.nixlore.dev> <337471.patch.32ad55e98a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337471#discussion_r1731517649
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtz/default.nix b/pkgs/tools/misc/rtz/default.nix
> @@ -27,6 +27,12 @@ rustPlatform.buildRustPackage rec {
>      };
>    };
>  
> +  patches = [
> +    # Use a vendored version of uitoipa-swagger-ui which does not require
> +    # network access at build time.
> +    ./vendored-uitoipa-swagger-ui.patch

Seems like we could avoid the patch by fetching it ourselves in a FOD and setting SWAGGER_UI_DOWNLOAD_URL to a file: URL.
