From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/25] acme-dns: 1.1 -> 1.1-unstable-2024-12-15, unpin Go builder, mark broken on darwin
Date: Fri, 28 Mar 2025 14:36:42 +0000
Message-ID: <394017.patch.46f46dd8f7c5@nixpkgs.nixlore.dev>
In-Reply-To: <394017@nixpkgs.nixlore.dev>
References: <394017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394017/commits/46f46dd8f7c52e87c977a3d815184d57beff2f5d
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/servers/dns/acme-dns/default.nix | 22 +++++++++++++++++-----
 pkgs/top-level/all-packages.nix       |  4 +---
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/dns/acme-dns/default.nix b/pkgs/servers/dns/acme-dns/default.nix
index 6359b9dac221..bb840e282707 100644
--- a/pkgs/servers/dns/acme-dns/default.nix
+++ b/pkgs/servers/dns/acme-dns/default.nix
@@ -3,20 +3,30 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
+  stdenv,
 }:
 
 buildGoModule rec {
   pname = "acme-dns";
-  version = "1.0";
+  # Unstable version to allow building with toolchains later than EOL Go 1.22,
+  # see https://github.com/joohoi/acme-dns/issues/365
+  version = "1.1-unstable-2024-12-15";
 
   src = fetchFromGitHub {
     owner = "joohoi";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-qQwvhouqzkChWeu65epgoeMNqZyAD18T+xqEMgdMbhA=";
+    repo = "acme-dns";
+    rev = "b7a0a8a7bcef39f6158dd596fe716594a170d362";
+    hash = "sha256-UApFNcU6a6nzpwbIJv1LLmXVTGLzY0HQBlRATq2s9x8=";
   };
 
-  vendorHash = "sha256-q/P+cH2OihvPxPj2XWeLsTBHzQQABp0zjnof+Ys/qKo=";
+  # Fetching of goModules fails with 'go: updates to go.mod needed'
+  postPatch = ''
+    substituteInPlace go.mod \
+      --replace-fail 'go 1.22' 'go 1.22.0' \
+      --replace-fail 'toolchain go1.22.0' 'toolchain go1.24.1'
+  '';
+
+  vendorHash = "sha256-pKEOmMF1lvm/CU1n3ykh6YvtRNH/2i+0AvOJzq8eets=";
 
   postInstall = ''
     install -D -m0444 -t $out/lib/systemd/system ./acme-dns.service
@@ -32,5 +42,7 @@ buildGoModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ emilylange ];
     mainProgram = "acme-dns";
+    # Tests time out on darwin.
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97a319d1245f..d2396c7ac802 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1031,9 +1031,7 @@ with pkgs;
   _7zz = darwin.apple_sdk_11_0.callPackage ../tools/archivers/7zz { };
   _7zz-rar = _7zz.override { enableUnfree = true; };
 
-  acme-dns = callPackage ../servers/dns/acme-dns/default.nix {
-    buildGoModule = buildGo122Module; # https://github.com/joohoi/acme-dns/issues/365
-  };
+  acme-dns = callPackage ../servers/dns/acme-dns/default.nix { };
 
   acquire = with python3Packages; toPythonApplication acquire;
 
