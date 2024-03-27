From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] mdbook-tools: init at 0.1.2
Date: Wed, 27 Mar 2024 08:29:06 +0000
Message-ID: <287219.rc1540659302@nixpkgs.nixlore.dev>
In-Reply-To: <287219.r1962612211@nixpkgs.nixlore.dev>
References: <287219@nixpkgs.nixlore.dev> <287219.r1962612211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287219#discussion_r1540659302
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-tools/package.nix b/pkgs/by-name/md/mdbook-tools/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "mdbook-tools";
> +  version = "0.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mcmah309";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
