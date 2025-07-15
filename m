From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] separateDebugInfo: add symlinks to executable and source for debuginfod support
Date: Tue, 15 Jul 2025 12:16:28 +0000
Message-ID: <394674.c3073374056@nixpkgs.nixlore.dev>
In-Reply-To: <394674@nixpkgs.nixlore.dev>
References: <394674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394674#issuecomment-3073374056
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did this break jetbrain jdk?
It now fails with `BOOT_JDK: unbound variable` ([hydra](https://hydra.nixos.org/build/302055595/nixlog/3))
But BOOT_JDK is clearly defined:
https://github.com/NixOS/nixpkgs/blob/62e0f05ede1da0d54515d4ea8ce9c733f12d9f08/pkgs/development/compilers/jetbrains-jdk/default.nix#L61

EDIT: yep, setting
```
  separateDebugInfo = false;
  __structuredAttrs = false;
  ```
  fixes jetbrains.jdk build for me
