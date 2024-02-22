From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rudimentary support of VPP
Date: Thu, 22 Feb 2024 14:08:24 +0000
Message-ID: <290529.rc1499304316@nixpkgs.nixlore.dev>
In-Reply-To: <290529.rc1498969150@nixpkgs.nixlore.dev>
References: <290529@nixpkgs.nixlore.dev> <290529.rc1498969150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290529#discussion_r1499304316
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,52 @@
> [...]
> +    };
> +    systemd.services.vpp = {
> +      description = "Vector Packet Processing process";
> +      after = [ "syslog.target" "network.target" "auditd.service" ];
> +      serviceConfig = {
> +        ExecStartPre = [
> +          "-${pkgs.coreutils}/bin/rm -f /dev/shm/db /dev/shm/global_vm /dev/shm/vpe-api"
> +          "-/run/current-system/sw/bin/modprobe uio_pci_generic"

Yep, will do
