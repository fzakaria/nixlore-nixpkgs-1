From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tbump: init at 6.11.0
Date: Wed, 12 Jun 2024 18:57:06 +0000
Message-ID: <318548.rc1636946045@nixpkgs.nixlore.dev>
In-Reply-To: <318548.patch.1fc321ee73e3@nixpkgs.nixlore.dev>
References: <318548@nixpkgs.nixlore.dev> <318548.patch.1fc321ee73e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318548#discussion_r1636946045
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tb/tbump/package.nix b/pkgs/by-name/tb/tbump/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "tbump";
> +  version = "6.11.0";
> +  pyproject = true;
> +
> +  disabled = python3Packages.pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
