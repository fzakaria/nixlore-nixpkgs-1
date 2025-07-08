From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hostname-debian: set main program and use in more places
Date: Tue, 08 Jul 2025 06:07:21 +0000
Message-ID: <422282.rc2191562871@nixpkgs.nixlore.dev>
In-Reply-To: <422282.patch.c21be3563ed3@nixpkgs.nixlore.dev>
References: <422282@nixpkgs.nixlore.dev> <422282.patch.c21be3563ed3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422282#discussion_r2191562871
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-data.nix b/nixos/modules/virtualisation/ec2-data.nix
> @@ -34,7 +34,7 @@ with lib;
>          ${optionalString (config.networking.hostName == "") ''
>            echo "setting host name..."
>            if [ -s /etc/ec2-metadata/hostname ]; then
> -              ${pkgs.nettools}/bin/hostname $(cat /etc/ec2-metadata/hostname)
> +              ${lib.getExe hostname-debian} -F /etc/ec2-metadata/hostname

I've got `undefined variable 'hostname-debian'`. Shouldn't it be `pkgs.hostname-debian`?
