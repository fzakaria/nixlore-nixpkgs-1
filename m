From: "dimkNevidimk" <dimkNevidimk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysinit-reactivation.target takes ages on `nixos rebuild`
Date: Wed, 04 Jun 2025 21:51:25 +0000
Message-ID: <313696.c2941651135@nixpkgs.nixlore.dev>
In-Reply-To: <313696@nixpkgs.nixlore.dev>
References: <313696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313696#issuecomment-2941651135
X-GitHub-Login: dimkNevidimk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As someone already [mentioned in the discource](https://discourse.nixos.org/t/nixos-switch-rebuild-quite-long-to-run-restarting-sysinit-reactivation-target/40955/5) it is because of vbox guest additions. Try disabling it in configuration.nix:
```nix
virtualisation.virtualbox.guest.enable = false;
```
`sysinit-reactivation.target` waits on those guys to become available:
```bash
> systemctl list-units | grep dead 
  dev-vboxguest.device  loaded inactive dead      start /dev/vboxguest
  virtualbox.service   loaded inactive dead      start VirtualBox Guest Services
```
it actually waits a minute and a half:
```
> systemctl status dev-vboxguest.device
Jun 04 23:48:22 lenovo-l14 systemd[1]: Expecting device /dev/vboxguest...
Jun 04 23:49:52 lenovo-l14 systemd[1]: dev-vboxguest.device: Job dev-vboxguest.device/start timed out.
Jun 04 23:49:52 lenovo-l14 systemd[1]: Timed out waiting for device /dev/vboxguest.
Jun 04 23:49:52 lenovo-l14 systemd[1]: dev-vboxguest.device: Job dev-vboxguest.device/start failed with result 'timeout'.
```
