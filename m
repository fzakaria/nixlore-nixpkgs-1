From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-upgrade.service and nixos-rebuild-switch-configuration.service (system.autoUpgrade) hang and do not exit
Date: Mon, 14 Oct 2024 13:43:42 +0000
Message-ID: <347315.c2411314880@nixpkgs.nixlore.dev>
In-Reply-To: <347315@nixpkgs.nixlore.dev>
References: <347315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347315#issuecomment-2411314880
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```text
># systemctl status autoupdate.service
● autoupdate.service - Signed system auto-update.
     Loaded: loaded (/etc/systemd/system/autoupdate.service; linked; preset: ignored)
     Active: activating (start) since Mon 2024-10-14 12:56:46 MSK; 3h 45min ago
 Invocation: 9bd116cc97e44e579cc57821633d8301
TriggeredBy: ● autoupdate.timer
   Main PID: 2274 (autoupdate-star)
         IP: 2.1G in, 44.8M out
         IO: 451M read, 86.6M written
      Tasks: 5 (limit: 18399)
     Memory: 14M (peak: 3.5G swap: 44K swap peak: 44K)
        CPU: 1min 11.433s
     CGroup: /system.slice/autoupdate.service
             ├─2274 /nix/store/izpf49b74i15pcr9708s3xdwyqs4jxwl-bash-5.2p32/bin/bash /nix/store/8daz9p2adkf851vd5wq82ainppfq52fp-unit-script-autoupdate-start/bin/autoupdate-start
             ├─2296 make switch
             ├─2300 /nix/store/516kai7nl5dxr792c0nzq0jp8m4zvxpi-bash-5.2p32/bin/bash /nix/store/sdg1fzgzwikr36p2zd36vfqmh281h1hl-nixos-rebuild/bin/nixos-rebuild switch --option eval-cache false --fallback --print-build-logs --verbose --flake .
             ├─2586 "ssh: /root/.ssh/nixbuilder@10.0.0.1:22143.socket [mux]"
             └─4501 systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER= --collect --no-ask-password --pipe --quiet --same-dir --service-type=exec --unit=nixos-rebuild-switch-to-configuration --wait /nix/store/8av5wjkcli5x3d0dbpc00zw6qda4a49i-nixos-system-laptop-24.11.20241006.c31898a/bin/switch-to-configuration switch

Oct 14 12:57:41 laptop autoupdate-start[2327]: linking '/nix/store/8av5wjkcli5x3d0dbpc00zw6qda4a49i-nixos-system-laptop-24.11.20241006.c31898a/initrd' to '/nix/store/.links/0r3rrfjr157lb0v7sx200pj9fls7d0xnvawg8f1fi2mnwhk6iwbm'
Oct 14 12:57:41 laptop autoupdate-start[2327]: linking '/nix/store/8av5wjkcli5x3d0dbpc00zw6qda4a49i-nixos-system-laptop-24.11.20241006.c31898a/append-initrd-secrets' to '/nix/store/.links/1pwmzwfn2qxijka08fmys8rdpsixprg9a50padl594j27hv7dsqs'
Oct 14 12:57:41 laptop autoupdate-start[2327]: linking '/nix/store/8av5wjkcli5x3d0dbpc00zw6qda4a49i-nixos-system-laptop-24.11.20241006.c31898a/systemd' to '/nix/store/.links/104ahjvj74pq1hbvsyllwxh68x9mgd0qr9r6dfpj0mw9q68h9wrx'
Oct 14 12:57:41 laptop autoupdate-start[2327]: linking '/nix/store/8av5wjkcli5x3d0dbpc00zw6qda4a49i-nixos-system-laptop-24.11.20241006.c31898a/extra-dependencies' to '/nix/store/.links/0ip26j2h11n1kgkz36rl4akv694yz65hr72q4kv4b3lxcbi65b3p'
Oct 14 12:57:41 laptop autoupdate-start[2327]: linking '/nix/store/8av5wjkcli5x3d0dbpc00zw6qda4a49i-nixos-system-laptop-24.11.20241006.c31898a/kernel-modules' to '/nix/store/.links/1kavw6l9awd7zbb73gkjq581fh7z6rds1rd2chk3jmp3z45y0ig9'
Oct 14 12:57:41 laptop autoupdate-start[2327]: linking '/nix/store/8av5wjkcli5x3d0dbpc00zw6qda4a49i-nixos-system-laptop-24.11.20241006.c31898a/kernel' to '/nix/store/.links/1viq6adh9qcc5zqnnz65p0v0w21z42n49wka5xn7khp3s0nfkvz5'
Oct 14 12:57:41 laptop autoupdate-start[2300]: $ nix-env -p /nix/var/nix/profiles/system --set /nix/store/8av5wjkcli5x3d0dbpc00zw6qda4a49i-nixos-system-laptop-24.11.20241006.c31898a
Oct 14 12:57:41 laptop autoupdate-start[2300]: $ systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER= --collect --no-ask-password --pipe --quiet --same-dir --service-type=exec --unit=nixos-rebuild-switch-to-configuration --wait true
Oct 14 12:57:41 laptop autoupdate-start[2300]: Using systemd-run to switch configuration.
Oct 14 12:57:41 laptop autoupdate-start[2300]: $ systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER= --collect --no-ask-password --pipe --quiet --same-dir --service-type=exec --unit=nixos-rebuild-switch-to-configuration --wait /nix/store/8av5wjkcli5x3d0dbpc00zw6qda4a49i-nixos-system-laptop-24.11.20241006.c31898a/bin/switch-to-configuration switch
```

As you can see, it has been "activating" for almost 4 hours now. Manual restarting solves the issue immediately.
