From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.makeScopeWithSplicing': pass spliced to f instead of unspliced self
Date: Fri, 03 Nov 2023 03:24:49 +0000
Message-ID: <265136.patch.885b390f2a28@nixpkgs.nixlore.dev>
In-Reply-To: <265136@nixpkgs.nixlore.dev>
References: <265136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265136/commits/885b390f2a28f12ae4833f8c8c57bc9f9a274952
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
pyqtwebengine = pkgs.libsForQt5.callPackage ../development/python-modules/pyqtwebengine {
  pythonPackages = self;
};
```

```
nix-repl> lib.elemAt pkgsCross.aarch64-multiplatform.python3Packages.pyqtwebengine.nativeBuildInputs 11
«derivation /nix/store/mjizwsczps5xs5cxvj5qqcmgja6nrdwl-python3.11-sip-6.7.11-aarch64-unknown-linux-gnu.drv»
```

```
nix-repl> lib.elemAt pkgsCross.aarch64-multiplatform.python3Packages.pyqtwebengine.nativeBuildInputs 11
«derivation /nix/store/2hfhw8l0mry7yjli6z4w79rlhs9g8n0k-python3.11-sip-6.7.11.drv»
```
---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 61bb531d2f62..4c0006c352c5 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -357,7 +357,7 @@ rec {
         pkgsTargetTarget = otherSplices.selfTargetTarget;
       };
       spliced = extra spliced0 // spliced0 // keep self;
-      self = f self // {
+      self = f spliced // {
         newScope = scope: newScope (spliced // scope);
         callPackage = newScope spliced; # == self.newScope {};
         # N.B. the other stages of the package set spliced in are *not*
