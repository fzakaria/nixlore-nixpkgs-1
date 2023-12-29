From: "MarcCoquand" <MarcCoquand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Libargon2 does not properly update LD_LIBRARY_PATH (Fatal error: exception Dl.DL_error("libargon2.so.1: cannot open shared object file: No such file or directory"))
Date: Fri, 29 Dec 2023 15:49:05 +0000
Message-ID: <277559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277559
X-GitHub-Login: MarcCoquand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

I currently am trying to use Libargon for my project as a system dependency. It installs without fail, however, I get errors when I try to run my program that depends on it I get the error 

```
Fatal error: exception Dl.DL_error("libargon2.so.1: cannot open shared object file: No such file or directory")
```

I was able to resolve it on linux by adding the flag

```
export LD_LIBRARY_PATH=$(nix eval --raw nixpkgs#libargon2.outPath)/lib:$LD_LIBRARY_PATH
```
However, this doesn't solve the issue for OS X, where  I get the error
```
Fatal error: exception Dl.Dl_error("dlopen(libargon2.so.1, 0x000A): tried: 'libargon2.so.1' (no such file)
```

Which with my limited knowledge I assume is due to it missing from the OS X library path.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277559
