From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logiops: init
Date: Fri, 09 Feb 2024 07:09:17 +0000
Message-ID: <287399.rc1483939674@nixpkgs.nixlore.dev>
In-Reply-To: <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
References: <287399@nixpkgs.nixlore.dev> <287399.patch.14d265d20e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287399#discussion_r1483939674
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,164 @@
> [...]
> +      after = [ "multi-user.target" ];
> +      wants = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = "${pkgs.logiops}/bin/logid";
> +        Restart = "always";
> +        # Ensures that the hid_logitech_hidpp module is loaded before logid starts
> +        # https://github.com/PixlOne/logiops/issues/269#issuecomment-1012608838
> +        ExecStartPre = "${pkgs.kmod}/bin/modprobe hid_logitech_hidpp || :";

An alternative solution is to use a `udev` rule to restart the service after the kernel module has loaded:
```nix
  # Add a udev rule to restart `logiops` when the mouse is connected
  # https://github.com/PixlOne/logiops/issues/156#issuecomment-1887054527
  services.udev.extraRules = ''
    ACTION=="add", KERNEL=="hid_logitech_hidpp", RUN+="${pkgs.systemd}/bin/systemctl --no-block restart logiops.service"
  '';
```

I'm not quite sure which approach would be more suitable for this application.
