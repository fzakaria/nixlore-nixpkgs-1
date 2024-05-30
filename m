From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] simpleBluez: init at 0.7.3, simpleDBus: init at 0.7.3, zmkBATx: init at 1.0.1
Date: Thu, 30 May 2024 11:42:45 +0000
Message-ID: <315844.rc1620548900@nixpkgs.nixlore.dev>
In-Reply-To: <315844.patch.91c4c979a93f@nixpkgs.nixlore.dev>
References: <315844@nixpkgs.nixlore.dev> <315844.patch.91c4c979a93f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315844#discussion_r1620548900
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simpleBluez/package.nix b/pkgs/by-name/si/simpleBluez/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +, lib
> +}:
> +let
> +  pname = "simpleBluez";
> +  version = "0.7.3";
> +  src = fetchFromGitHub {
> +    owner = "OpenBluetoothToolbox";
> +    repo = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
