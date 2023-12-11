From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.aarch64-darwin.stdenv
Date: Mon, 11 Dec 2023 09:57:19 +0000
Message-ID: <273442.c1849710233@nixpkgs.nixlore.dev>
In-Reply-To: <273442@nixpkgs.nixlore.dev>
References: <273442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273442#issuecomment-1849710233
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `$ nix-instantiate . -A pkgsCross.aarch64-darwin.stdenv --argstr system x86_64-darwin` on `linux` confirms the infinite recursion.

Bisecting:

```
$ git bisect start origin/master origin/nixpkgs-23.05-darwin
$ git bisect run nix-instantiate . -A pkgsCross.aarch64-darwin.stdenv --argstr system x86_64-darwin

commit bcbdb800cf7659d6ff36ac114121a056fe8c9656
Date:   Sun Jun 11 13:14:08 2023 -0400

    llvmPackages: 11 -> 16 on Darwin

 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
```

bcbdb800cf7659d6ff36ac114121a056fe8c9656 sounds very plausible.
