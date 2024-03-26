From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Tue, 26 Mar 2024 01:47:35 +0000
Message-ID: <294641.rc1538485434@nixpkgs.nixlore.dev>
In-Reply-To: <294641.rc1536667845@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev> <294641.rc1536667845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#discussion_r1538485434
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sunshine.nix b/nixos/modules/services/networking/sunshine.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +    services.udev.packages = [ cfg.package ];
> +
> +    security.wrappers.sunshine = mkIf cfg.capSysAdmin {
> +      owner = "root";
> +      group = "root";
> +      capabilities = "cap_sys_admin+p";
> +      source = "${getExe cfg.package}";

Fixed, thanks.
