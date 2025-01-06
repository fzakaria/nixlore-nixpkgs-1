From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-tools: init at 0.1.2
Date: Mon, 06 Jan 2025 18:56:20 +0000
Message-ID: <304836.rc1904521655@nixpkgs.nixlore.dev>
In-Reply-To: <304836.patch.5f085b48fb3a@nixpkgs.nixlore.dev>
References: <304836@nixpkgs.nixlore.dev> <304836.patch.5f085b48fb3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304836#discussion_r1904521655
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-tools/package.nix b/pkgs/by-name/md/mdbook-tools/package.nix
> @@ -0,0 +1,26 @@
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
