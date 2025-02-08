From: "bartman" <bartman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lldb_19
Date: Sat, 08 Feb 2025 21:17:29 +0000
Message-ID: <380196.c2645944815@nixpkgs.nixlore.dev>
In-Reply-To: <380196@nixpkgs.nixlore.dev>
References: <380196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380196#issuecomment-2645944815
X-GitHub-Login: bartman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced this on raspberrypi (aarch64) with home-manager setup.

```
$ nix build 'nixpkgs#lldb'
...
error: builder for '/nix/store/f5jskhf9m14bgwwpdzfy4h2v9jklazs8-lldb-19.1.7.drv' failed with exit code 1;
       last 10 log lines:
       > patching script interpreter paths in /nix/store/n7qjwgnyvkyjg93fq5rvyk5n74rl9g2s-lldb-19.1.7-dev
       > shrinking RPATHs of ELF executables and libraries in /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib
       > shrinking /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib/lib/liblldbIntelFeatures.so.19.1
       > shrinking /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib/lib/liblldb.so.19.1.7
       > checking for references to /tmp/nix-build-lldb-19.1.7.drv-0/ in /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib...
       > patching script interpreter paths in /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib
       > stripping (with command strip and flags -S -p) in  /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib/lib
       > rewriting symlink /nix/store/m2a55zmrdafavxcwqn1grbmivsbs9ag0-lldb-19.1.7/share/vscode/extensions/llvm-org.lldb-dap-0.2.0/bin/lldb-dap to be relative to /nix/store/m2a55zmrdafavxcwqn1grbmivsbs9ag0-lldb-19.1.7
       > ERROR: noBrokenSymlinks: the symlink /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib/lib/python3.12/site-packages/lldb/lldb-argdumper points to a missing target /nix/store/bh01jmr7dlbbclykswsamdhisixq6q3x-lldb-19.1.7-lib/bin/lldb-argdumper
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/f5jskhf9m14bgwwpdzfy4h2v9jklazs8-lldb-19.1.7.drv'.
```

full logs are here...

[f5jskhf9m14bgwwpdzfy4h2v9jklazs8-lldb-19.1.7.drv.log](https://github.com/user-attachments/files/18722249/f5jskhf9m14bgwwpdzfy4h2v9jklazs8-lldb-19.1.7.drv.log)
