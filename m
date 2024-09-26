From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amiberry: init at 5.7.4
Date: Thu, 26 Sep 2024 14:30:36 +0000
Message-ID: <344667.rc1777192226@nixpkgs.nixlore.dev>
In-Reply-To: <344667.patch.b82dd5b61753@nixpkgs.nixlore.dev>
References: <344667@nixpkgs.nixlore.dev> <344667.patch.b82dd5b61753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344667#discussion_r1777192226
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amiberry/package.nix b/pkgs/by-name/am/amiberry/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "amiberry";
> +  version = "5.7.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "BlitterStudio";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
