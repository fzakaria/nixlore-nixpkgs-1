From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunshine: fix systemd user service
Date: Sun, 17 Mar 2024 20:26:51 +0000
Message-ID: <295918.rc1527608519@nixpkgs.nixlore.dev>
In-Reply-To: <295918.rc1527605932@nixpkgs.nixlore.dev>
References: <295918@nixpkgs.nixlore.dev> <295918.rc1527605932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295918#discussion_r1527608519
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sunshine/default.nix b/pkgs/servers/sunshine/default.nix
> @@ -163,6 +163,10 @@ stdenv'.mkDerivation rec {
>        --replace '@PROJECT_NAME@' 'Sunshine' \
>        --replace '@PROJECT_DESCRIPTION@' 'Self-hosted game stream host for Moonlight' \
>        --replace '/usr/bin/env systemctl start --u sunshine' 'sunshine'
> +
> +    substituteInPlace packaging/linux/sunshine.service.in \
> +      --replace '@PROJECT_DESCRIPTION@' 'Self-hosted game stream host for Moonlight' \

https://github.com/NixOS/nixpkgs/pull/296747 see here for examples
