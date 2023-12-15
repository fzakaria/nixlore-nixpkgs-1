From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: console.font is correctly set, but then unset
Date: Fri, 15 Dec 2023 21:44:51 +0000
Message-ID: <274545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274545
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

I've just set up a new machine with nixos-23.11. I have the following lines in my `configuration.nix`: 
```
console = {
    earlySetup = true;
    packages = [ pkgs.terminus_font ];
    font = "ter-122n";
};
```

When I boot up, I see the font get correctly set, but then for some reason the screen goes blank and reloads with the font reverted. See the gif below:

![boot-gif](https://github.com/NixOS/nixpkgs/assets/22868730/43685a68-5ac5-470f-90be-67ec0d5f4a44)

A couple of additional points:
- Removing `earlySetup` doesn't help.
- The workaround described [here](https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-1853743958) doesn't work, so I think this is a separate issue.

### Steps To Reproduce
1. Build device with nixos-23.11
2. Set console.font
3. Reboot

### Expected behavior
The font `ter-122n` is correctly set and remains set.

### Notify maintainers

@Artturin 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 23.11 (Tapir), 23.11.1779.cf28ee258fd5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274545
