From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] makeWrapper: default to makeBinaryWrapper for windows
Date: Mon, 23 Dec 2024 04:42:29 +0000
Message-ID: <367556.patch.5f431277d25b@nixpkgs.nixlore.dev>
In-Reply-To: <367556@nixpkgs.nixlore.dev>
References: <367556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367556/commits/5f431277d25b2445995fe250c8e2f6d681e1c6d8
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b267d0432be..ec2547ddb201 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -686,7 +686,7 @@ with pkgs;
   makeInitrdNG = callPackage ../build-support/kernel/make-initrd-ng.nix;
   makeInitrdNGTool = callPackage ../build-support/kernel/make-initrd-ng-tool.nix { };
 
-  makeWrapper = makeShellWrapper;
+  makeWrapper = if stdenv.targetPlatform.isWindows then makeBinaryWrapper else makeShellWrapper;
 
   makeShellWrapper = makeSetupHook {
     name = "make-shell-wrapper-hook";
