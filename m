From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] muvm: init from krun as 0.4.1; libkrunfw: 4.5.1 -> 4.9.0; libkrun: 1.9.8 -> 1.11.2
Date: Fri, 11 Apr 2025 15:53:21 +0000
Message-ID: <397932.rc2039838074@nixpkgs.nixlore.dev>
In-Reply-To: <397932.patch.16263fc6e9e5@nixpkgs.nixlore.dev>
References: <397932@nixpkgs.nixlore.dev> <397932.patch.16263fc6e9e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397932#discussion_r2039838074
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    runtimeInputs = [
> +      coreutils
> +    ];
> +    text = ''
> +      if [[ ! -f /etc/NIXOS ]]; then exit; fi
> +
> +      ln -s /run/muvm-host/run/current-system /run/current-system
> +      ln -s /run/muvm-host/run/opengl-driver /run/opengl-driver

Not every system has `/run/opengl-driver` even if it is NixOS
