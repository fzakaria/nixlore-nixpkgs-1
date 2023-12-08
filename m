From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electron_bin variants still have issues finding lib*GL
Date: Fri, 08 Dec 2023 14:08:49 +0000
Message-ID: <272912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272912
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
https://github.com/NixOS/nixpkgs/issues/269104 / https://github.com/NixOS/nixpkgs/pull/269345 is still present in the electron*-bin variants

Would need a fix similar to vscode/spotify/... #272028 

This only really affects users of EOL electron versions, since everything recent is using the source-built electron derivation by default on Linux (and I have no idea if/how Mac OS is affected by this issue, probably not).

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix run electron_27-bin
2. Observe errors: `ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory`


CC _the electron-bin maintainers_ @travisbhartwell @manveru  @prusnak

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272912
