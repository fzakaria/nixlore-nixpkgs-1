From: "Peter Waller" <p@pwaller.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic: Allow commutation with pkgsLLVM
Date: Tue, 10 Dec 2024 09:10:07 +0000
Message-ID: <363855.patch.2f46f269934a@nixpkgs.nixlore.dev>
In-Reply-To: <363855@nixpkgs.nixlore.dev>
References: <363855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363855/commits/2f46f269934a01d9e7bd60648ddd53487df394b9
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this commit, pkgsStatic.pkgsLLVM.hello would give a static
binary built with LLVM, but pkgsLLVM.pkgsStatic would not.

The reason is that pkgsStatic would not supply the LLVM attributes into
the crossSystem, but pkgsLLVM built on top of pkgsStatic.

This can be confusing to users, since if they pick the wrong ordering,
they may conclude that these two don't compose, when they do.

Before commit:

```
$ nix eval --system x86_64-linux -f . pkgsStatic.pkgsLLVM.hello.outPath
"/nix/store/4b2fmnp5ishi4jzm2hhfs5a7gpj2ig6p-hello-static-x86_64-unknown-linux-musl-2.12.1"
$ nix eval --system x86_64-linux -f . pkgsLLVM.pkgsStatic.hello.outPath
"/nix/store/al3jmj73mczwlc9adbcy3ljxxvn99jam-hello-static-x86_64-unknown-linux-musl-2.12.1"
```

(The other is not built with LLVM).

After commit, they're the same:

```
$ nix eval --system x86_64-linux -f . pkgsStatic.pkgsLLVM.hello.outPath
"/nix/store/4b2fmnp5ishi4jzm2hhfs5a7gpj2ig6p-hello-static-x86_64-unknown-linux-musl-2.12.1"
$ nix eval --system x86_64-linux -f . pkgsLLVM.pkgsStatic.hello.outPath
"/nix/store/4b2fmnp5ishi4jzm2hhfs5a7gpj2ig6p-hello-static-x86_64-unknown-linux-musl-2.12.1"
```
---
 pkgs/top-level/stage.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 78c22d4f70e2..99c2a256f913 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -309,7 +309,11 @@ let
       overlays = [ (self': super': {
         pkgsStatic = super';
       })] ++ overlays;
-      crossSystem = {
+      crossSystem = (
+        builtins.intersectAttrs {
+          useLLVM = true; linker = true; # Allow pkgsStatic to commute with pkgsLLVM.
+        } stdenv.hostPlatform
+      ) // {
         isStatic = true;
         config = lib.systems.parse.tripleFromSystem (
           if stdenv.hostPlatform.isLinux
