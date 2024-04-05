From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Perlless profile conflicts with apparmor
Date: Fri, 05 Apr 2024 11:13:47 +0000
Message-ID: <301809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301809
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When enabling `apparmor`, eg. through the hardened profile, it installs an [apparmor profile](https://github.com/NixOS/nixpkgs/blob/841e26462b694d4e1933901139d23f0267b7010b/nixos/modules/security/apparmor/includes.nix#L241) for `perl`. This triggers the [forbiddenDependenciesRegex check](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/perlless.nix#L29C10-L29C36) for the string `perl`, making it impossible to use both.

I do appreciate the idea of actually making sure that there is no perl available in the resulting closure, but I fear that the current check may be a bit to ambitious to be practical.

### Notify maintainers
@nikstur

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301809
