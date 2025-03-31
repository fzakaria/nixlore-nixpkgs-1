From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 31 Mar 2025 04:45:40 +0000
Message-ID: <347797.rc2020406074@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc2009213472@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc2009213472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r2020406074
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,518 @@
> [...]
> +          "syslog.target"
> +          "network.target"
> +          "auditd.service"
> +        ];
> +        serviceConfig = {
> +          ExecStartPre =
> +            [
> +              "-${pkgs.coreutils}/bin/rm -f /dev/shm/db /dev/shm/global_vm /dev/shm/vpe-api"

Official default VPP service. https://s3-docs.fd.io/vpp/25.02/gettingstarted/running/index.html#systemd-file-vpp-service
