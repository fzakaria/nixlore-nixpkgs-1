From: "YodaDaCoda" <YodaDaCoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/nbfc-linux: init
Date: Tue, 18 Mar 2025 11:01:49 +0000
Message-ID: <390869.rc2000777065@nixpkgs.nixlore.dev>
In-Reply-To: <390869.rc2000577862@nixpkgs.nixlore.dev>
References: <390869@nixpkgs.nixlore.dev> <390869.rc2000577862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390869#discussion_r2000777065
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

Not sure what you mean by IFD. I'm doing this to validate that the provided `configName` is available in `nbfc-linux` (used in the assertions). Is there a better/nicer way of doing this?
