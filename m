From: "gungun974" <gungun974@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Tue, 18 Jun 2024 05:47:03 +0000
Message-ID: <320463.rc1643842315@nixpkgs.nixlore.dev>
In-Reply-To: <320463.rc1643785378@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev> <320463.rc1643785378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#discussion_r1643842315
X-GitHub-Login: gungun974
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/fish-lsp/default.nix b/pkgs/development/tools/language-servers/fish-lsp/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  fetchFromGitHub,
> +  yarn,
> +  fish,
> +  nodejs,
> +}: let
> +  version = "1.0.6";
> +
> +  pname = "fish-lsp";

`version` is reuse in the `fetchFromGitHub` and the `mkDerivation` so create a common variable make sense.

`pname` is not reuse anywhere else except in the `mkDerivation` so I can move it directly inside it.
