From: "khankul" <khankul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nekoray: sing-box TUN doesn't work
Date: Mon, 26 Aug 2024 22:42:47 +0000
Message-ID: <337578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337578
X-GitHub-Login: khankul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nekoray supports different proxy cores, the out-of-the-box choices being Xray and sing-box. TUN mode works with Xray, but attempting to use it with sing-box results in an error after entering the password. (I'm debugging an issue where the proxy starts to leak my local IP in some places, so for starters I really need to check of the issue persists with sing-box.)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Confirm that TUN mode works with Xray core using a valid proxy
2. Switch the core to sing-box, and restart the program
3. Make sure no other nekoray/nekobox processes are running in the background
4. Test a proxy connection with sing-box core
5. Initialize TUN mode with sing-box core

### Expected behavior
After accepting the password, a TUN adapter is set up and the traffic is routed through it.

### Screenshots
![image](https://github.com/user-attachments/assets/a10a4e69-ea02-425b-8916-664b31027626)

### Additional context
This problem was not present on Arch Linux, with the same version of nekoray.

### Notify maintainers
@TomaSajt :wave: 

### Metadata
Using the latest kernel and a mess in channels because I've installed this install out of another install on the same disk (because I craved bcachefs), which didn't carry the proper channels over. Let me know if it's not how it should look.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.4, NixOS, 24.05 (Uakari), 24.05.3914.c3d4ac725177`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05, nixos-24.05-24.05, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337578
