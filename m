From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] quickwit: Set default config file. Fixes #289000
Date: Mon, 01 Apr 2024 11:18:38 +0000
Message-ID: <300660.patch.5c60517f1814@nixpkgs.nixlore.dev>
In-Reply-To: <300660@nixpkgs.nixlore.dev>
References: <300660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300660/commits/5c60517f18141c5c22d1f2500e6863b5753b1e04
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/quickwit/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/servers/search/quickwit/default.nix b/pkgs/servers/search/quickwit/default.nix
index 5e205b40bac5..0cb907b59542 100644
--- a/pkgs/servers/search/quickwit/default.nix
+++ b/pkgs/servers/search/quickwit/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, makeWrapper
 , rustPlatform
 , nix-update-script
 , protobuf
@@ -33,6 +34,10 @@ rustPlatform.buildRustPackage rec {
 
   sourceRoot = "${src.name}/quickwit";
 
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
   buildInputs = [
     rust-jemalloc-sys
   ] ++ lib.optionals stdenv.isDarwin [ Security ];
@@ -53,6 +58,14 @@ rustPlatform.buildRustPackage rec {
   PROTOC = "${protobuf}/bin/protoc";
   PROTOC_INCLUDE = "${protobuf}/include";
 
+  # * Set default config file via `QW_CONFIG`, otherwise `quickwit run`
+  #   will fail to start. See https://github.com/NixOS/nixpkgs/issues/289000
+  postInstall = ''
+    mkdir -p $out/share/quickwit/config
+    cp ../config/quickwit.yaml $out/share/quickwit/config/quickwit.yaml
+    wrapProgram $out/bin/quickwit --set-default QW_CONFIG $out/share/quickwit/config/quickwit.yaml
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   checkFlags = [
