From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Tue, 18 Mar 2025 12:38:58 +0000
Message-ID: <388514.rc2000954657@nixpkgs.nixlore.dev>
In-Reply-To: <388514@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2000954657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fw-fanctrl.nix b/nixos/modules/services/hardware/fw-fanctrl.nix
> @@ -0,0 +1,129 @@
> [...]
> +    # Create suspend config
> +    environment.etc."systemd/system-sleep/fw-fanctrl-suspend.sh".source =
> +      pkgs.writeShellScript "fw-fanctrl-suspend"
> +        (
> +          builtins.replaceStrings
> +            [ ''/usr/bin/python3 "%PREFIX_DIRECTORY%/bin/fw-fanctrl"'' "/bin/bash" ]
> +            [ "${pkgs.fw-fanctrl}/bin/fw-fanctrl" "" ]
> +            (builtins.readFile ../services/system-sleep/fw-fanctrl-suspend)

That probably also triggers IFD. Please patch that in the package directly.
