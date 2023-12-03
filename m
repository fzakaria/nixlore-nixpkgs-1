From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 23.05 & 23.11 Issues with Qt applications (dark theme and emoji rendering)
Date: Sun, 03 Dec 2023 14:33:09 +0000
Message-ID: <271879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271879
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since I migrated from 22.11 to 23.05 (and now to 23.11 where all the issues still persist) I got some bugs that I see every day. I was lazy about reporting it earlier, and hoped it would be fixed in 23.11 by some Qt libs update for example. But now in 23.11 it’s still there as in 23.05.

1. `keepassxc` (Qt-based app) starts using dark or light color scheme with approximately 50%/50% chance (it’s supposed to be dark by the config):

   ``` nix 
   qt = {
     enable = true;
     platformTheme = "gnome";
     style = "adwaita-dark";
   };
   ```

   ![2023-12-03 16-11-50](https://github.com/NixOS/nixpkgs/assets/799353/fefd9d4f-6b58-4e6d-9603-a82e8d9224c5)

   ![2023-12-03 16-12-08](https://github.com/NixOS/nixpkgs/assets/799353/14181bf8-e5f7-4c2f-b14e-ae86e4882a77)

   I can’t figure out a pattern, to me it seems random. I can’t say whether it would be a light or dark theme when I run the app, can’t tell what it depends on. I can just run and close it in a loop and it would randomly be one or another. The log is always empty, I don’t see any errors or warnings.

   In 22.05 it was working just fine. Always the dark theme, as configured in my NixOS config.

2. The second issue is in `nheko` (QML app) with emojis. They are not rendered in the message typing field, and in the quick search (by Ctrl+K). But everywhere else it’s rendered just fine (rooms list, chat, etc.). In 22.05 emojis were rendered properly everywhere. When I migrated to 23.05 the Nheko version did not change, so I can tell for sure it’s not an internal regression in Nheko.

   ![2023-12-03 16-22-03](https://github.com/NixOS/nixpkgs/assets/799353/e2e7041b-bae4-44f6-8c71-43e3eeef59c2)

   ![2023-12-03 16-22-15](https://github.com/NixOS/nixpkgs/assets/799353/bc84490d-85e6-4a0a-a824-c1cc0e10bab0)

### Steps To Reproduce

Steps to reproduce the behavior:

1. Configure Qt theme to be dark like this:

   ``` nix 
   qt = {
     enable = true;
     platformTheme = "gnome";
     style = "adwaita-dark";
   };
   ```

1. Run and close `keepassxc` in a loop multiple times
1. Observe that it rendered with either light or dark theme randomly picking one or another

1. In Nheko try to type an emoji (using `:` sign or copy-paste it from somewhere)
2. Observe it’s either square box (unknown char) or a plain text (non-colored) sign

### Expected behavior

1. `keepassxc` to always start with a dark theme.
2. Emojies in Nheko to be rendered both in the message typing field and quick search window

### Screenshots

KeePassXC:

![2023-12-03 16-12-08](https://github.com/NixOS/nixpkgs/assets/799353/5e54a6b4-abe4-4833-9a47-de8c29be9137)
![2023-12-03 16-11-50](https://github.com/NixOS/nixpkgs/assets/799353/c06e20fe-482b-420b-afa5-5881aa804f79)

Nheko:

![2023-12-03 16-22-15](https://github.com/NixOS/nixpkgs/assets/799353/42014ed1-0b38-448a-bf6e-aa51793cfc9f)
![2023-12-03 16-22-03](https://github.com/NixOS/nixpkgs/assets/799353/6842cd94-33e3-4204-b071-8df1e17a3505)
![2023-12-03 16-21-51](https://github.com/NixOS/nixpkgs/assets/799353/314a5773-e4a3-43ef-b2d3-8fa763d85307)
![2023-12-03 16-21-10](https://github.com/NixOS/nixpkgs/assets/799353/bc83205f-fdd3-4975-8223-6298cdc94937)

### Additional context

``` nix
  qt = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita-dark";
  };
```

### Notify maintainers

- KeePassXC @jonafato @BlankParticle 
- Nheko @Ekleog @fpletz 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.3, NixOS, 23.11 (Tapir), 23.11.1115.5de0b32be6e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos, nixos-unstable"`
 - channels(wenzel): `"nixpkgs-test"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271879
