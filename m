From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcp: init at 0.5.0
Date: Wed, 24 Jan 2024 17:23:33 +0000
Message-ID: <277116.rc1465301853@nixpkgs.nixlore.dev>
In-Reply-To: <277116.rc1465296913@nixpkgs.nixlore.dev>
References: <277116@nixpkgs.nixlore.dev> <277116.rc1465296913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277116#discussion_r1465301853
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rcp";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "wykurz";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
