From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ghidra package isn't running on macOS?
Date: Wed, 17 Jul 2024 20:56:42 +0000
Message-ID: <327500.c2234267604@nixpkgs.nixlore.dev>
In-Reply-To: <327500@nixpkgs.nixlore.dev>
References: <327500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327500#issuecomment-2234267604
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Ghidra.app file works on my machine, running `open /nix/store/rmbsmd5ir3p7ynjl4lqglddjjbhr725w-ghidra-11.1.1/Applications/Ghidra.app` does open Ghidra.

It's worth noting though that the binary it runs is actually just a symlink for the `ghidraRun` script:

```
$ ls -la /nix/store/rmbsmd5ir3p7ynjl4lqglddjjbhr725w-ghidra-11.1.1/Applications/Ghidra.app/Contents/MacOS/Ghidra
/nix/store/rmbsmd5ir3p7ynjl4lqglddjjbhr725w-ghidra-11.1.1/Applications/Ghidra.app/Contents/MacOS/Ghidra -> ../../../../lib/ghidra/ghidraRun
```

This is the same script run by the ghidra binary:

```
$ ls -la /nix/store/rmbsmd5ir3p7ynjl4lqglddjjbhr725w-ghidra-11.1.1/bin/ghidra
lrwxr-xr-x  1 root  nixbld  23  1 jan  1970 /nix/store/rmbsmd5ir3p7ynjl4lqglddjjbhr725w-ghidra-11.1.1/bin/ghidra -> ../lib/ghidra/ghidraRun
```

So that's kinda strange. I'm on an M1 mac, running macOS 14.5
