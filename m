From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Sun, 10 Nov 2024 18:57:14 +0000
Message-ID: <350645.rc1835760338@nixpkgs.nixlore.dev>
In-Reply-To: <350645.patch.6091da47e56b@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.patch.6091da47e56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1835760338
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pds.nix b/nixos/modules/services/web-apps/pds.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.pds = {
> +      description = "pds";
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {

Could common hardening options be enabled in this service? See things like `ProtectProc`, `ProtectHome`, etc.

Ref: 
https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#Sandboxing 
https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#Capabilities 
https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectProc=
