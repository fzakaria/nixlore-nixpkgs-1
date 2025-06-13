From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Fri, 13 Jun 2025 12:27:39 +0000
Message-ID: <413785.rc2144990734@nixpkgs.nixlore.dev>
In-Reply-To: <413785.patch.5cfcf8915266@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev> <413785.patch.5cfcf8915266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#discussion_r2144990734
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code-cursor/package.nix b/pkgs/by-name/co/code-cursor/package.nix
> @@ -196,4 +89,20 @@ stdenvNoCC.mkDerivation {
>      platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
    platforms = [
      "aarch64-linux"
      "x86_64-linux"
    ] ++ lib.platforms.darwin;
```
Last nitpick, platforms.linux is overused, since we only have support of "x86_64-linux" and   "aarch64-linux", we should use them explicitly.
```
nix-repl> lib.platforms.linux
[
  "aarch64-linux"
  "armv5tel-linux"
  "armv6l-linux"
  "armv7a-linux"
  "armv7l-linux"
  "i686-linux"
  "loongarch64-linux"
  "m68k-linux"
  "microblaze-linux"
  "microblazeel-linux"
  "mips-linux"
  "mips64-linux"
  "mips64el-linux"
  "mipsel-linux"
  "powerpc64-linux"
  "powerpc64le-linux"
  "riscv32-linux"
  "riscv64-linux"
  "s390-linux"
  "s390x-linux"
  "x86_64-linux"
]
```
