From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonvpn-gui: 4.6.0 -> 4.7.3
Date: Thu, 07 Nov 2024 22:11:44 +0000
Message-ID: <354170.c2463332319@nixpkgs.nixlore.dev>
In-Reply-To: <354170@nixpkgs.nixlore.dev>
References: <354170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354170#issuecomment-2463332319
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an upstream issue, where they aren't checking if the `self.distro_manager` is initialized before using it.
https://github.com/ProtonVPN/proton-vpn-gtk-app/blob/stable/proton/vpn/app/gtk/widgets/headerbar/menu/settings/early_access.py#L301

```
  File "/nix/store/i15jvsh3hvhmn4vjwcyc1hf9yka02vrh-protonvpn-gui-4.7.1/lib/python3.12/site-packages/proton/vpn/app/gtk/widgets/headerbar/menu/settings/early_access.py", line 235, in get_setting
    _, beta_package_installed = self._find_installed_repo_packages()
                                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/i15jvsh3hvhmn4vjwcyc1hf9yka02vrh-protonvpn-gui-4.7.1/lib/python3.12/site-packages/proton/vpn/app/gtk/widgets/headerbar/menu/settings/early_access.py", line 301, in _find_installed_repo_packages
    self.distro_manager.list_installed_packages_command.split()
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'list_installed_packages_command'
```

EDIT: I've raised an issue on their bug tracker for this: https://github.com/ProtonVPN/proton-vpn-gtk-app/issues/81
