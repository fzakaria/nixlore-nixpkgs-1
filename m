From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentelemetry-cpp: fix CMake target include dirs
Date: Sun, 21 Jul 2024 07:45:38 +0000
Message-ID: <328851.patch.2b99603e3188@nixpkgs.nixlore.dev>
In-Reply-To: <328851@nixpkgs.nixlore.dev>
References: <328851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328851/commits/2b99603e3188a4f2a84515bb92c9695c3879ecb9
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentelemetry-cpp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
index 5efc256b5467..50fea23f761d 100644
--- a/pkgs/by-name/op/opentelemetry-cpp/package.nix
+++ b/pkgs/by-name/op/opentelemetry-cpp/package.nix
@@ -66,6 +66,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" "dev" ];
 
+  postInstall = ''
+    substituteInPlace $out/lib/cmake/opentelemetry-cpp/opentelemetry-cpp-target.cmake \
+      --replace-fail "\''${_IMPORT_PREFIX}/include" "$dev/include"
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
