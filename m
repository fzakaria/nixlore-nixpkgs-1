From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Wed, 11 Dec 2024 14:44:29 +0000
Message-ID: <361461.rc1880335001@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#discussion_r1880335001
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/new-kernel.nix b/nixos/modules/profiles/new-kernel.nix
> @@ -0,0 +1,15 @@
> [...]
> +{
> +  boot.kernelPackages = pkgs.linuxPackages_latest;
> +  boot.supportedFilesystems = [ "bcachefs" ];
> +  # Might be required as a workaround for bcachefs bug
> +  # https://github.com/NixOS/nixpkgs/issues/32279#issuecomment-1093682970
> +  boot.postBootCommands = ''
> +    ${lib.getExe pkgs.keyutils "keyctl"} link @u @s
> +  '';

But this should be part of the bcachefs module no?
