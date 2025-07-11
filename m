From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobetween: 0.8.0 -> 0.8.1
Date: Fri, 11 Jul 2025 14:02:20 +0000
Message-ID: <424327.patch.70dd3fef16b7@nixpkgs.nixlore.dev>
In-Reply-To: <424327@nixpkgs.nixlore.dev>
References: <424327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424327/commits/70dd3fef16b704509f2968863c5d357facd058c6
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gobetween/gomod.patch | 13 ----------
 pkgs/by-name/go/gobetween/package.nix | 36 ++++++++++++++++-----------
 2 files changed, 22 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/go/gobetween/gomod.patch

diff --git a/pkgs/by-name/go/gobetween/gomod.patch b/pkgs/by-name/go/gobetween/gomod.patch
deleted file mode 100644
index 2f0fb408061f..000000000000
--- a/pkgs/by-name/go/gobetween/gomod.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/go.mod b/src/go.mod
-index 3242342..795c306 100644
---- a/src/go.mod
-+++ b/src/go.mod
-@@ -28,7 +28,7 @@ require (
- 	github.com/juju/go4 v0.0.0-20160222163258-40d72ab9641a // indirect
- 	github.com/juju/persistent-cookiejar v0.0.0-20171026135701-d5e5a8405ef9 // indirect
- 	github.com/juju/webbrowser v1.0.0 // indirect
--	github.com/lxc/lxd v0.0.0-20200706202337-814c96fcec74
-+	github.com/lxc/lxd v0.0.0-20200727014606-0d408e8e8ebb
- 	github.com/mattn/go-colorable v0.1.7 // indirect
- 	github.com/miekg/dns v1.1.30
- 	github.com/mitchellh/go-testing-interface v1.14.0 // indirect
diff --git a/pkgs/by-name/go/gobetween/package.nix b/pkgs/by-name/go/gobetween/package.nix
index ca795661eeee..27f5eb3f04b7 100644
--- a/pkgs/by-name/go/gobetween/package.nix
+++ b/pkgs/by-name/go/gobetween/package.nix
@@ -6,39 +6,47 @@
   enableStatic ? stdenv.hostPlatform.isStatic,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gobetween";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "yyyar";
     repo = "gobetween";
-    rev = version;
-    sha256 = "0bxf89l53sqan9qq23rwawjkcanv9p61sw56zjqhyx78f0bh0zbc";
+    tag = finalAttrs.version;
+    hash = "sha256-xmyqDi2q7J909cWMec9z2u0DJVJjzv86vjYkSfw/3o8=";
   };
 
-  patches = [
-    ./gomod.patch
-  ];
+  vendorHash = "sha256-3jv0dSsJg90J64Ay7USkUOi8cF1Sj+A7v/snJEdJPFU=";
+
+  env = {
+    CGO_ENABLED = 0;
+  };
 
   buildPhase = ''
+    runHook preBuild
+
     make -e build${lib.optionalString enableStatic "-static"}
-  '';
 
-  vendorHash = null;
+    runHook postBuild
+  '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     cp bin/gobetween $out/bin
     cp -r share $out/share
     cp -r config $out/share
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Modern & minimalistic load balancer for the Сloud era";
     homepage = "https://gobetween.io";
-    license = licenses.mit;
-    maintainers = with maintainers; [ tomberek ];
-    broken = true; # vendor isn't reproducible with go > 1.17: nix-build -A $name.goModules --check
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomberek ];
+    mainProgram = "gobetween";
   };
-}
+})
