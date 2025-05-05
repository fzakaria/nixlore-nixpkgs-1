From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: verify udev rules using udevadm
Date: Mon, 05 May 2025 14:09:15 +0000
Message-ID: <404323.rc2073525246@nixpkgs.nixlore.dev>
In-Reply-To: <404323.rc2073323580@nixpkgs.nixlore.dev>
References: <404323@nixpkgs.nixlore.dev> <404323.rc2073323580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404323#discussion_r2073525246
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -147,6 +147,9 @@ let
>            exit 1
>          fi
>  
> +        # Verify all the udev rules
> +        ${lib.getExe' config.systemd.package "udevadm"} verify --resolve-names=never $out

LGTM! Here's how it looks without the last commit:
```
udev-rules> building '/nix/store/hgc1fgrskp08ixjc48nm89lww92y7ihl-udev-rules.drv'
udev-rules> Adding rules for package /nix/store/c7vkh7sslvdqdpzyvmdki1fmx8fzzr8h-ipv6-privacy-extensions.rules
udev-rules> Copying /nix/store/c7vkh7sslvdqdpzyvmdki1fmx8fzzr8h-ipv6-privacy-extensions.rules/etc/udev/rules.d/98-ipv6-privacy-extensions.rules to /nix/store/arkvadv8p3ihf31n27j1ld0lj47ydi56-udev-rules/98-ipv6-priv
acy-extensions.rules
udev-rules> Adding rules for package /nix/store/gxmswrdcjqly4bikqmxrbjkcyq7gm0k7-ipv6-privacy-extensions.rules
udev-rules> Copying /nix/store/gxmswrdcjqly4bikqmxrbjkcyq7gm0k7-ipv6-privacy-extensions.rules/etc/udev/rules.d/99-ipv6-privacy-extensions.rules to /nix/store/arkvadv8p3ihf31n27j1ld0lj47ydi56-udev-rules/99-ipv6-priv
acy-extensions.rules
udev-rules> Adding rules for package /nix/store/5w68lgp4mpvjpppby4r8w78v47wcb6sk-lvm2-aarch64-unknown-linux-gnu-2.03.31
udev-rules> Copying /nix/store/5w68lgp4mpvjpppby4r8w78v47wcb6sk-lvm2-aarch64-unknown-linux-gnu-2.03.31/lib/udev/rules.d/10-dm.rules to /nix/store/arkvadv8p3ihf31n27j1ld0lj47ydi56-udev-rules/10-dm.rules
udev-rules> Copying /nix/store/5w68lgp4mpvjpppby4r8w78v47wcb6sk-lvm2-aarch64-unknown-linux-gnu-2.03.31/lib/udev/rules.d/11-dm-lvm.rules to /nix/store/arkvadv8p3ihf31n27j1ld0lj47ydi56-udev-rules/11-dm-lvm.rules
udev-rules> Copying /nix/store/5w68lgp4mpvjpppby4r8w78v47wcb6sk-lvm2-aarch64-unknown-linux-gnu-2.03.31/lib/udev/rules.d/13-dm-disk.rules to /nix/store/arkvadv8p3ihf31n27j1ld0lj47ydi56-udev-rules/13-dm-disk.rules
udev-rules> Copying /nix/store/5w68lgp4mpvjpppby4r8w78v47wcb6sk-lvm2-aarch64-unknown-linux-gnu-2.03.31/lib/udev/rules.d/69-dm-lvm.rules to /nix/store/arkvadv8p3ihf31n27j1ld0lj47ydi56-udev-rules/69-dm-lvm.rules
udev-rules> Copying /nix/store/5w68lgp4mpvjpppby4r8w78v47wcb6sk-lvm2-aarch64-unknown-linux-gnu-2.03.31/lib/udev/rules.d/95-dm-notify.rules to /nix/store/arkvadv8p3ihf31n27j1ld0lj47ydi56-udev-rules/95-dm-notify.rule
s
udev-rules> Adding rules for package /nix/store/l74d9y1q0irp4wm7s9hkh07wpxlnxxmy-bcache-tools-aarch64-unknown-linux-gnu-1.0.8
udev-rules> Copying /nix/store/l74d9y1q0irp4wm7s9hkh07wpxlnxxmy-bcache-tools-aarch64-unknown-linux-gnu-1.0.8/lib/udev/rules.d/69-bcache.rules to /nix/store/arkvadv8p3ihf31n27j1ld0lj47ydi56-udev-rules/69-bcache.rule
s
udev-rules> Adding rules for package /nix/store/d7c6fvnd7hqm4lxa93mh4f6m9xm9vxvg-extra-udev-rules
udev-rules> Copying /nix/store/d7c6fvnd7hqm4lxa93mh4f6m9xm9vxvg-extra-udev-rules/etc/udev/rules.d/99-local.rules to /nix/store/arkvadv8p3ihf31n27j1ld0lj47ydi56-udev-rules/99-local.rules
udev-rules> Adding rules for package /nix/store/p5ic14fyzmhg23x34ylbnaswxazikcgi-extra-hwdb-file
udev-rules> Checking that all programs called by relative paths in udev rules exist in /nix/store/z5y3ra2w63jbbxwjdz2vsi5brlzlx2rw-systemd-aarch64-unknown-linux-gnu-257.5/lib/udev... OK
udev-rules> Checking that all programs called by absolute paths in udev rules exist... OK
udev-rules> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 90: /nix/store/z5y3ra2w63jbbxwjdz2vsi5brlzlx2rw-systemd-aarch64-unknown-linux-gnu-257.5/bin/udevadm: cannot execute binary file: E
xec format error
```
