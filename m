From: "credmp" <credmp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardware acceleration for Chromium fails while Vulkan and VA-API are available
Date: Sun, 31 Mar 2024 11:12:55 +0000
Message-ID: <299773.c2028649957@nixpkgs.nixlore.dev>
In-Reply-To: <299773@nixpkgs.nixlore.dev>
References: <299773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299773#issuecomment-2028649957
X-GitHub-Login: credmp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running `nixos-unstable` chromium with the `VK_LOADER_DEBUG=driver` environment variable shows it does not find any icds, which leads me to think it is using the unpatched ANGLE vulkan loader.

True, it outputs the following (for sake of completeness):

```
DRIVER:            Searching for driver manifest files
DRIVER:               In following locations:
DRIVER:                  /home/arjen/.config/vulkan/icd.d
DRIVER:                  /etc/xdg/vulkan/icd.d
DRIVER:                  /home/arjen/.nix-profile/etc/xdg/vulkan/icd.d
DRIVER:                  /nix/profile/etc/xdg/vulkan/icd.d
DRIVER:                  /home/arjen/.local/state/nix/profile/etc/xdg/vulkan/icd.d
DRIVER:                  /etc/profiles/per-user/arjen/etc/xdg/vulkan/icd.d
DRIVER:                  /nix/var/nix/profiles/default/etc/xdg/vulkan/icd.d
DRIVER:                  /run/current-system/sw/etc/xdg/vulkan/icd.d
DRIVER:                  /etc/vulkan/icd.d
DRIVER:                  /home/arjen/.local/share/vulkan/icd.d
DRIVER:                  /nix/store/z6f8mmayq23q4rc3g39l9z06gd6d0q2s-cups-2.4.7/share/vulkan/icd.d
DRIVER:                  /nix/store/askhmqjgv40k9apkr5p8ic3228aammh9-gtk+3-3.24.41/share/vulkan/icd.d
DRIVER:                  /nix/store/3hcvaz4nwqcipxdlrddg5hjfz89s9v5q-gtk4-4.12.5/share/vulkan/icd.d
DRIVER:                  /nix/store/ycv1q2dxxvsl24bx4j7zdmnp6b5y88gn-adwaita-icon-theme-45.0/share/vulkan/icd.d
DRIVER:                  /nix/store/j2v9q24rqg69964x1cnqxr34pqvsra0n-hicolor-icon-theme-0.17/share/vulkan/icd.d
DRIVER:                  /nix/store/80bnrnbvzl0f4yjg1b2m0941v7dg2gzs-gsettings-desktop-schemas-45.0/share/gsettings-schemas/gsettings-desktop-schemas-45.0/vulkan/icd.d
DRIVER:                  /nix/store/askhmqjgv40k9apkr5p8ic3228aammh9-gtk+3-3.24.41/share/gsettings-schemas/gtk+3-3.24.41/vulkan/icd.d
DRIVER:                  /nix/store/3hcvaz4nwqcipxdlrddg5hjfz89s9v5q-gtk4-4.12.5/share/gsettings-schemas/gtk4-4.12.5/vulkan/icd.d
DRIVER:                  /nix/store/qmq1whvfjhijwand4wagvb3ws89dx64a-desktops/share/vulkan/icd.d
DRIVER:                  /home/arjen/.nix-profile/share/vulkan/icd.d
DRIVER:                  /nix/profile/share/vulkan/icd.d
DRIVER:                  /home/arjen/.local/state/nix/profile/share/vulkan/icd.d
DRIVER:                  /etc/profiles/per-user/arjen/share/vulkan/icd.d
DRIVER:                  /nix/var/nix/profiles/default/share/vulkan/icd.d
DRIVER:                  /run/current-system/sw/share/vulkan/icd.d
DRIVER:               Found no files
DRIVER:            Searching for driver manifest files
DRIVER:               In following locations:
DRIVER:                  /home/arjen/.config/vulkan/icd.d
DRIVER:                  /etc/xdg/vulkan/icd.d
DRIVER:                  /home/arjen/.nix-profile/etc/xdg/vulkan/icd.d
DRIVER:                  /nix/profile/etc/xdg/vulkan/icd.d
DRIVER:                  /home/arjen/.local/state/nix/profile/etc/xdg/vulkan/icd.d
DRIVER:                  /etc/profiles/per-user/arjen/etc/xdg/vulkan/icd.d
DRIVER:                  /nix/var/nix/profiles/default/etc/xdg/vulkan/icd.d
DRIVER:                  /run/current-system/sw/etc/xdg/vulkan/icd.d
DRIVER:                  /etc/vulkan/icd.d
DRIVER:                  /home/arjen/.local/share/vulkan/icd.d
DRIVER:                  /nix/store/z6f8mmayq23q4rc3g39l9z06gd6d0q2s-cups-2.4.7/share/vulkan/icd.d
DRIVER:                  /nix/store/askhmqjgv40k9apkr5p8ic3228aammh9-gtk+3-3.24.41/share/vulkan/icd.d
DRIVER:                  /nix/store/3hcvaz4nwqcipxdlrddg5hjfz89s9v5q-gtk4-4.12.5/share/vulkan/icd.d
DRIVER:                  /nix/store/ycv1q2dxxvsl24bx4j7zdmnp6b5y88gn-adwaita-icon-theme-45.0/share/vulkan/icd.d
DRIVER:                  /nix/store/j2v9q24rqg69964x1cnqxr34pqvsra0n-hicolor-icon-theme-0.17/share/vulkan/icd.d
DRIVER:                  /nix/store/80bnrnbvzl0f4yjg1b2m0941v7dg2gzs-gsettings-desktop-schemas-45.0/share/gsettings-schemas/gsettings-desktop-schemas-45.0/vulkan/icd.d
DRIVER:                  /nix/store/askhmqjgv40k9apkr5p8ic3228aammh9-gtk+3-3.24.41/share/gsettings-schemas/gtk+3-3.24.41/vulkan/icd.d
DRIVER:                  /nix/store/3hcvaz4nwqcipxdlrddg5hjfz89s9v5q-gtk4-4.12.5/share/gsettings-schemas/gtk4-4.12.5/vulkan/icd.d
DRIVER:                  /nix/store/qmq1whvfjhijwand4wagvb3ws89dx64a-desktops/share/vulkan/icd.d
DRIVER:                  /home/arjen/.nix-profile/share/vulkan/icd.d
DRIVER:                  /nix/profile/share/vulkan/icd.d
DRIVER:                  /home/arjen/.local/state/nix/profile/share/vulkan/icd.d
DRIVER:                  /etc/profiles/per-user/arjen/share/vulkan/icd.d
DRIVER:                  /nix/var/nix/profiles/default/share/vulkan/icd.d
DRIVER:                  /run/current-system/sw/share/vulkan/icd.d
DRIVER:               Found no files
DRIVER:            Searching for driver manifest files
DRIVER:               In following locations:
DRIVER:                  /home/arjen/.config/vulkan/icd.d
DRIVER:                  /etc/xdg/vulkan/icd.d
DRIVER:                  /home/arjen/.nix-profile/etc/xdg/vulkan/icd.d
DRIVER:                  /nix/profile/etc/xdg/vulkan/icd.d
DRIVER:                  /home/arjen/.local/state/nix/profile/etc/xdg/vulkan/icd.d
DRIVER:                  /etc/profiles/per-user/arjen/etc/xdg/vulkan/icd.d
DRIVER:                  /nix/var/nix/profiles/default/etc/xdg/vulkan/icd.d
DRIVER:                  /run/current-system/sw/etc/xdg/vulkan/icd.d
DRIVER:                  /etc/vulkan/icd.d
DRIVER:                  /home/arjen/.local/share/vulkan/icd.d
DRIVER:                  /nix/store/z6f8mmayq23q4rc3g39l9z06gd6d0q2s-cups-2.4.7/share/vulkan/icd.d
DRIVER:                  /nix/store/askhmqjgv40k9apkr5p8ic3228aammh9-gtk+3-3.24.41/share/vulkan/icd.d
DRIVER:                  /nix/store/3hcvaz4nwqcipxdlrddg5hjfz89s9v5q-gtk4-4.12.5/share/vulkan/icd.d
DRIVER:                  /nix/store/ycv1q2dxxvsl24bx4j7zdmnp6b5y88gn-adwaita-icon-theme-45.0/share/vulkan/icd.d
DRIVER:                  /nix/store/j2v9q24rqg69964x1cnqxr34pqvsra0n-hicolor-icon-theme-0.17/share/vulkan/icd.d
DRIVER:                  /nix/store/80bnrnbvzl0f4yjg1b2m0941v7dg2gzs-gsettings-desktop-schemas-45.0/share/gsettings-schemas/gsettings-desktop-schemas-45.0/vulkan/icd.d
DRIVER:                  /nix/store/askhmqjgv40k9apkr5p8ic3228aammh9-gtk+3-3.24.41/share/gsettings-schemas/gtk+3-3.24.41/vulkan/icd.d
DRIVER:                  /nix/store/3hcvaz4nwqcipxdlrddg5hjfz89s9v5q-gtk4-4.12.5/share/gsettings-schemas/gtk4-4.12.5/vulkan/icd.d
DRIVER:                  /nix/store/qmq1whvfjhijwand4wagvb3ws89dx64a-desktops/share/vulkan/icd.d
DRIVER:                  /home/arjen/.nix-profile/share/vulkan/icd.d
DRIVER:                  /nix/profile/share/vulkan/icd.d
DRIVER:                  /home/arjen/.local/state/nix/profile/share/vulkan/icd.d
DRIVER:                  /etc/profiles/per-user/arjen/share/vulkan/icd.d
DRIVER:                  /nix/var/nix/profiles/default/share/vulkan/icd.d
DRIVER:                  /run/current-system/sw/share/vulkan/icd.d
DRIVER:               Found no files
DRIVER:            Searching for driver manifest files
DRIVER:               In following locations:
DRIVER:                  /home/arjen/.config/vulkan/icd.d
DRIVER:                  /etc/xdg/vulkan/icd.d
DRIVER:                  /home/arjen/.nix-profile/etc/xdg/vulkan/icd.d
DRIVER:                  /nix/profile/etc/xdg/vulkan/icd.d
DRIVER:                  /home/arjen/.local/state/nix/profile/etc/xdg/vulkan/icd.d
DRIVER:                  /etc/profiles/per-user/arjen/etc/xdg/vulkan/icd.d
DRIVER:                  /nix/var/nix/profiles/default/etc/xdg/vulkan/icd.d
DRIVER:                  /run/current-system/sw/etc/xdg/vulkan/icd.d
DRIVER:                  /etc/vulkan/icd.d
DRIVER:                  /home/arjen/.local/share/vulkan/icd.d
DRIVER:                  /nix/store/z6f8mmayq23q4rc3g39l9z06gd6d0q2s-cups-2.4.7/share/vulkan/icd.d
DRIVER:                  /nix/store/askhmqjgv40k9apkr5p8ic3228aammh9-gtk+3-3.24.41/share/vulkan/icd.d
DRIVER:                  /nix/store/3hcvaz4nwqcipxdlrddg5hjfz89s9v5q-gtk4-4.12.5/share/vulkan/icd.d
DRIVER:                  /nix/store/ycv1q2dxxvsl24bx4j7zdmnp6b5y88gn-adwaita-icon-theme-45.0/share/vulkan/icd.d
DRIVER:                  /nix/store/j2v9q24rqg69964x1cnqxr34pqvsra0n-hicolor-icon-theme-0.17/share/vulkan/icd.d
DRIVER:                  /nix/store/80bnrnbvzl0f4yjg1b2m0941v7dg2gzs-gsettings-desktop-schemas-45.0/share/gsettings-schemas/gsettings-desktop-schemas-45.0/vulkan/icd.d
DRIVER:                  /nix/store/askhmqjgv40k9apkr5p8ic3228aammh9-gtk+3-3.24.41/share/gsettings-schemas/gtk+3-3.24.41/vulkan/icd.d
DRIVER:                  /nix/store/3hcvaz4nwqcipxdlrddg5hjfz89s9v5q-gtk4-4.12.5/share/gsettings-schemas/gtk4-4.12.5/vulkan/icd.d
DRIVER:                  /nix/store/qmq1whvfjhijwand4wagvb3ws89dx64a-desktops/share/vulkan/icd.d
DRIVER:                  /home/arjen/.nix-profile/share/vulkan/icd.d
DRIVER:                  /nix/profile/share/vulkan/icd.d
DRIVER:                  /home/arjen/.local/state/nix/profile/share/vulkan/icd.d
DRIVER:                  /etc/profiles/per-user/arjen/share/vulkan/icd.d
DRIVER:                  /nix/var/nix/profiles/default/share/vulkan/icd.d
DRIVER:                  /run/current-system/sw/share/vulkan/icd.d
DRIVER:               Found no files
ERROR | DRIVER:    vkCreateInstance: Found no drivers!
```
