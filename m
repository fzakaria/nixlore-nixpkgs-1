From: "generic-internet-user" <generic-internet-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove uses of 2to3 (removed in Python 3.13)
Date: Sat, 21 Jun 2025 12:09:48 +0000
Message-ID: <413845.c2993548704@nixpkgs.nixlore.dev>
In-Reply-To: <413845@nixpkgs.nixlore.dev>
References: <413845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413845#issuecomment-2993548704
X-GitHub-Login: generic-internet-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks gconf, as expected:

```
gconf> setting SOURCE_DATE_EPOCH to timestamp 1358820019 of file "GConf-3.2.6/ChangeLog"
gconf> Running phase: patchPhase
copying path '/nix/store/gpplify105axxia41cnpcxjzgl0igils-karchive-6.15.0' from 'http://router.lan:8081'
gconf> /nix/store/nlqc1vm5psq2jjr5df6z25gkxkfqbvxx-stdenv-linux/setup: line 269: 2to3: command not found
error: builder for '/nix/store/xn8y38dsc26cs2bbh6ylnhnj95fnagd6-gconf-3.2.6.drv' failed with exit code 127;
       last 6 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/rf8vbdgdsbv05vnn0cbwcvpqck45b3jk-GConf-3.2.6.tar.xz
       > source root is GConf-3.2.6
       > setting SOURCE_DATE_EPOCH to timestamp 1358820019 of file "GConf-3.2.6/ChangeLog"
       > Running phase: patchPhase
       > /nix/store/nlqc1vm5psq2jjr5df6z25gkxkfqbvxx-stdenv-linux/setup: line 269: 2to3: command not found
       For full logs, run:
         nix log /nix/store/xn8y38dsc26cs2bbh6ylnhnj95fnagd6-gconf-3.2.6.drv
```

In my case, `gnome2.GConf` was pulled in by `programs.nix-ld.libraries = [ ... pkgs.gnome2.GConf ... ];` so got rid of that
