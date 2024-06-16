From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve Flutter cross compiling
Date: Sun, 16 Jun 2024 02:23:18 +0000
Message-ID: <320171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320171
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, Flutter doesn't do great with cross compiling. Now that we have the engine merged, we should be able to rework the Flutter package itself (& most likely will include some work on the engine) to get cross compiling to be possible. The main goal is to be able to work on RISC-V (despite Flutter not supporting it upstream, we can use the local engine + some patches to enable this).

These need to be done:
- [ ] Move Flutter to use `callPackages` and ensure the update script can accept it
- [ ] Use `host`/`build`/`target` packages to make Flutter build for `buildPlatform` but target `targetPlatform` when cross compiling
- [ ] Use `host`/`build`/`target` packages to make the Flutter Engine build for `targetPlatform` when cross compiling

CC @NixOS/flutter

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320171
