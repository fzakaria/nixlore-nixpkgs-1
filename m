From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Thu, 27 Mar 2025 15:59:48 +0000
Message-ID: <392817.rc2017011898@nixpkgs.nixlore.dev>
In-Reply-To: <392817.rc2016981342@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev> <392817.rc2016981342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817#discussion_r2017011898
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bitbox-bridge.nix b/nixos/modules/services/hardware/bitbox-bridge.nix
> @@ -0,0 +1,68 @@
> [...]
> +      ++ lib.optionals (cfg.runOnMount) [
> +        (pkgs.writeTextFile {
> +          name = "bitbox-bridge-run-on-mount-udev-rules";
> +          destination = "/etc/udev/rules.d/99-bitbox-bridge-run-on-mount.rules";
> +          text = ''
> +            SUBSYSTEM=="usb", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2403", MODE="0660", GROUP="bitbox", TAG+="systemd", SYMLINK+="bitbox02", ENV{SYSTEMD_WANTS}="bitbox-bridge.service"
> +          '';
> +        })

No, the ones in the package does udevl acl however it doesn't register systemd device unit and make the service get triggered when device is plugged.
