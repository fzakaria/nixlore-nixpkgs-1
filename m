From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verapdf: add meta.platforms
Date: Thu, 13 Mar 2025 16:08:16 +0000
Message-ID: <389261.c2721810633@nixpkgs.nixlore.dev>
In-Reply-To: <389261@nixpkgs.nixlore.dev>
References: <389261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389261#issuecomment-2721810633
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would go with a change to https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ma/maven/package.nix#L78 which replaces it with a literal list.

I am sure this should fix the inconsistency on mavel-level, but then I don't really understand why `inherit (jdk_headless.meta) platforms;` in maven was wrong in the first place. 

```
nix-repl> :lf nixpkgs
Added 16 variables.

nix-repl> legacyPackages.x86_64-linux.maven.meta.platforms
[
  "i686-linux"
  "x86_64-linux"
  "aarch64-linux"
  "armv7l-linux"
  "armv6l-linux"
  "powerpc64le-linux"
  "riscv64-linux"
]

nix-repl> legacyPackages.x86_64-darwin.maven.meta.platforms
[
  "aarch64-darwin"
  "aarch64-linux"
  "x86_64-darwin"
  "x86_64-linux"
]

nix-repl> legacyPackages.x86_64-linux.jdk_headless.meta.platforms
[
  "i686-linux"
  "x86_64-linux"
  "aarch64-linux"
  "armv7l-linux"
  "armv6l-linux"
  "powerpc64le-linux"
  "riscv64-linux"
]

nix-repl> legacyPackages.x86_64-darwin.jdk_headless.meta.platforms
[
  "aarch64-darwin"
  "aarch64-linux"
  "x86_64-darwin"
  "x86_64-linux"
]
```
