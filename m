From: "YodaDaCoda" <YodaDaCoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/nbfc-linux: init
Date: Tue, 18 Mar 2025 12:11:34 +0000
Message-ID: <390869.rc2000908722@nixpkgs.nixlore.dev>
In-Reply-To: <390869.rc2000577862@nixpkgs.nixlore.dev>
References: <390869@nixpkgs.nixlore.dev> <390869.rc2000577862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390869#discussion_r2000908722
X-GitHub-Login: YodaDaCoda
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

i fixed this by switching to a `checkPhase` when writing the config. :)
