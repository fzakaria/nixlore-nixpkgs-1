From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/nbfc-linux: init
Date: Tue, 18 Mar 2025 11:22:11 +0000
Message-ID: <390869.rc2000822369@nixpkgs.nixlore.dev>
In-Reply-To: <390869.rc2000577862@nixpkgs.nixlore.dev>
References: <390869@nixpkgs.nixlore.dev> <390869.rc2000577862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390869#discussion_r2000822369
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nbfc-linux.nix b/nixos/modules/services/hardware/nbfc-linux.nix
> @@ -0,0 +1,61 @@
> [...]
> +    removeSuffix "\n" (
> +      builtins.readFile (
> +        pkgs.runCommand "nbfc-config-list" { } ''
> +          ${pkgs.nbfc-linux}/bin/nbfc config --list > $out
> +        ''
> +      )
> +    )
> +  );

IFD, is import-from-derivation, which slows down evaluation and is disallowed inside nixpkgs.
You can give the configList option an enum type of all configs there are, but running the list command and reading the result is not allowed.
