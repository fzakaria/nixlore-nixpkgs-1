From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squirreldisk: init at 0.3.4
Date: Sat, 24 Feb 2024 21:20:20 +0000
Message-ID: <291002.rc1501699542@nixpkgs.nixlore.dev>
In-Reply-To: <291002.patch.90115aa3885f@nixpkgs.nixlore.dev>
References: <291002@nixpkgs.nixlore.dev> <291002.patch.90115aa3885f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291002#discussion_r1501699542
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squirreldisk/package.nix b/pkgs/by-name/sq/squirreldisk/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  lib,
> +}: let
> +  pname = "squirreldisk";
> +  version = "0.3.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "adileo";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
