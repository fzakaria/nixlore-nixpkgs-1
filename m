From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Sun, 11 Feb 2024 23:38:41 +0000
Message-ID: <287399.rc1485689938@nixpkgs.nixlore.dev>
In-Reply-To: <287399.rc1485119583@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.rc1485119583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1485689938
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,164 @@
> [...]
> +      wants = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.logiops}/bin/logid";
> +        Restart = "always";
> +        # Ensures that the hid_logitech_hidpp module is loaded before logid starts
> +        # https://github.com/PixlOne/logiops/issues/269#issuecomment-1012608838
> +        ExecStartPre = "${pkgs.kmod}/bin/modprobe hid_logitech_hidpp || :";
> +        User = "root";

It seems like the service needs to be run as `root`:

https://github.com/PixlOne/logiops/issues/374#issuecomment-1561950210
