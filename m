From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `xcrun` shadows macOS development tools in `/usr/bin` in development shells
Date: Tue, 05 Nov 2024 17:28:53 +0000
Message-ID: <353875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353875
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the Darwin rework, `xcrun` is present in the standard environment. This means that executables like `/usr/bin/git` and `/usr/bin/python3` call out to it, and since we deliberately ignore `/usr/bin` in our `xcrun`, they fail even if the user has developer tools installed. This results in a bad user experience for Nix development shells.

We could fix this by, e.g., implementing a fallback where, if we cannot find a tool but otherwise would have found it in `/usr/bin` (indicating that `/usr/bin` is on the `$PATH`, so we’re presumably not in a hermetic build but some kind of development shell), we instead search for the tool inside a native toolchain and execute that.

cc @NixOS/darwin-core

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353875
