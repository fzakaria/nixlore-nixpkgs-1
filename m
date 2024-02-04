From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zydis: 4.0.0 -> 4.1.0
Date: Sun, 04 Feb 2024 21:42:50 +0000
Message-ID: <286371.rc1477455393@nixpkgs.nixlore.dev>
In-Reply-To: <286371.patch.4b68221fbaeb@nixpkgs.nixlore.dev>
References: <286371@nixpkgs.nixlore.dev> <286371.patch.4b68221fbaeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286371#discussion_r1477455393
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zydis/default.nix b/pkgs/development/libraries/zydis/default.nix
> @@ -13,33 +13,25 @@ let
> [...]
> -    hash = "sha256-/no/8FNa5LlwhZMSMao4/cwZk6GlamLjqr+isbh6tEI=";
> +    hash = "sha256-akusu0T7q5RX4KGtjRqqOFpW5i9Bd1L4RVZt8Rg3PJY=";
>    };
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ zycore ];
>    cmakeFlags = [
> -    "-DZYAN_SYSTEM_ZYCORE=ON"

No longer needed explicitly: Zydis now falls back to searching for a system-installed Zycore automatically if the submodule isn't available ([commit](https://github.com/zyantific/zydis/commit/49fa4db3f585a298041b56c15e677bb2e6d0810c)).
