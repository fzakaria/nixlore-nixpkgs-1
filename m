From: "Larry May" <192939+mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ops: 0.1.32 -> 0.1.43
Date: Wed, 09 Apr 2025 01:34:55 +0000
Message-ID: <397256.patch.218c0bb00494@nixpkgs.nixlore.dev>
In-Reply-To: <397256@nixpkgs.nixlore.dev>
References: <397256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397256/commits/218c0bb00494f5a066134e8e4581295ce6962045
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ops/package.nix | 41 ++++++++++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/ops/package.nix b/pkgs/by-name/op/ops/package.nix
index ae0ffffecc65..32031fdb304e 100644
--- a/pkgs/by-name/op/ops/package.nix
+++ b/pkgs/by-name/op/ops/package.nix
@@ -2,21 +2,39 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  buf,
+  grpc-gateway,
+  protoc-gen-go,
+  protoc-gen-go-grpc,
+  makeWrapper,
+  sudo,
+  runtimeShell,
+  iproute2,
+  bridge-utils,
+  dnsmasq,
 }:
 buildGoModule rec {
   pname = "ops";
-  version = "0.1.32";
+  version = "0.1.43";
+
+  nativeBuildInputs = [
+    buf
+    grpc-gateway
+    protoc-gen-go
+    protoc-gen-go-grpc
+    makeWrapper
+  ];
 
   src = fetchFromGitHub {
     owner = "nanovms";
     repo = pname;
     rev = version;
-    sha256 = "sha256-ac+17hywzyK7ChCP/nhwTP1WEIZ89+BKX9/YmsPpfg8=";
+    sha256 = "sha256-Mab8UpVnoVs64XX3NX14EOmqfJ9SS/ooYcaghQw70UI=";
   };
 
   proxyVendor = true; # Doesn't build otherwise
 
-  vendorHash = "sha256-65VvUy4vGTfZgsXGJVSc/yU5R5MhSKJyMMsvPOCThks=";
+  vendorHash = "sha256-dL5DGbn+SxT2gRkqkqy5TGZLEukg01nD4GPlgkUcD2c=";
 
   # Some tests fail
   doCheck = false;
@@ -28,6 +46,23 @@ buildGoModule rec {
     "-X github.com/nanovms/ops/lepton.Version=${version}"
   ];
 
+  preBuild = ''
+    export HOME=$(mktemp -d)
+    make generate
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/ops --prefix PATH ${
+      lib.makeBinPath [
+        bridge-utils
+        dnsmasq
+        iproute2
+        runtimeShell
+        sudo
+      ]
+    }
+  '';
+
   meta = with lib; {
     description = "Build and run nanos unikernels";
     homepage = "https://github.com/nanovms/ops";
