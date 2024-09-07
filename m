From: "jcleng" <jcleng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS 24.05 X11 not support?
Date: Sat, 07 Sep 2024 13:18:35 +0000
Message-ID: <340305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340305
X-GitHub-Login: jcleng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos23.05->24.05 and kde5->6

Can't  x11 only wayland to login.
```nix

  # Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.enableTCP=true;
  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable=true;
  services.displayManager.sddm.wayland.enable=true;
  services.displayManager.sddm.enableHidpi=true;
  services.desktopManager.plasma6.enable = true;

```



```shell
cat /etc/sddm.conf
......
[X11]
DisplayCommand=/nix/store/59pdyvwz627v9qg559c9hfvxkrlmnrac-Xsetup

......

cat /nix/store/59pdyvwz627v9qg559c9hfvxkrlmnrac-Xsetup
# is empty
```

wayland is really ready ? 3 different window postion of mouse in 3 positions?

![屏幕截图_20240907_210741](https://github.com/user-attachments/assets/e85c4bde-c1c6-40e9-81d7-04589132b1c5)
![屏幕截图_20240907_210752](https://github.com/user-attachments/assets/a6eaa470-7833-4fdf-b0d3-0585b05a6241)
![屏幕截图_20240907_210801](https://github.com/user-attachments/assets/0612163f-d71a-43a1-9cdc-c48091c22047)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340305
