From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: motif
Date: Mon, 08 Apr 2024 05:59:40 +0000
Message-ID: <302449.c2041923591@nixpkgs.nixlore.dev>
In-Reply-To: <302449@nixpkgs.nixlore.dev>
References: <302449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302449#issuecomment-2041923591
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar `x96_64-linux` reproducer:

```
$ nix build --impure --expr 'with import ./. {}; motif.override { stdenv = clangStdenv; }' -L
...
motif> XpmWrFFrI.c:122:7: error: call to undeclared library function 'strncpy' with type 'char *(char *, const char *, unsigned long)'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
motif>   122 |             strncpy(new_name, name, sizeof(new_name));
motif>       |             ^
```
