From: "roomcays" <roomcays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitwatch: add missing runtime dependencies
Date: Thu, 16 Jan 2025 16:55:30 +0000
Message-ID: <374343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374343
X-GitHub-Login: roomcays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I have described on [discourse thread](https://discourse.nixos.org/t/i-think-i-found-a-bug-in-gitwatch-package-but-i-dont-know-how-to-verify-and-possibly-fix-it/58167):

1. I have installed this packages system-wide on NixOS stable 24.11
2. when using `gitwatch` program from interactive shell it worked fine
3. I have then tried to put in under control of user-spaced *systemd* service unit to make it start automatically; this however could not happen due to errors:

```
Dec 31 22:34:50 hosthost gitwatch[3688625]: /nix/store/vabiazsm1vk3mcjhfx7cq31p211icx7s-gitwatch/bin/.gitwatch-wrapped: line 210: readlink: command not found
Dec 31 22:34:50 hosthost gitwatch[3688627]: /nix/store/vabiazsm1vk3mcjhfx7cq31p211icx7s-gitwatch/bin/.gitwatch-wrapped: line 225: sed: command not found
Dec 31 22:34:50 hosthost gitwatch[3688629]: /nix/store/vabiazsm1vk3mcjhfx7cq31p211icx7s-gitwatch/bin/.gitwatch-wrapped: line 273: grep: command not found
```

## Things done

I have added `gnused`, `gnugrep` and `coreutils` to the `package.nix` script.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- [x] Tested using `nixos-rebuild switch`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/374343
base-commit: 76792578741f30411be306105879bcddb0f9db33
