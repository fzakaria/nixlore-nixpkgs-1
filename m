From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tailspin: Patch the test binary path for the integration tests.
Date: Sun, 03 Nov 2024 18:21:25 +0000
Message-ID: <353457.patch.61e5a32cdd1e@nixpkgs.nixlore.dev>
In-Reply-To: <353457@nixpkgs.nixlore.dev>
References: <353457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353457/commits/61e5a32cdd1ec33cab5d33a7c3430eadeb49cbda
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tailspin/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/tailspin/default.nix b/pkgs/tools/misc/tailspin/default.nix
index 51e0c19590c8..bb4c046462b0 100644
--- a/pkgs/tools/misc/tailspin/default.nix
+++ b/pkgs/tools/misc/tailspin/default.nix
@@ -16,6 +16,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-ohfza2ti7Ar/9TV/WoTL5g6CPaONrxtr7nW0qmLdB/8=";
 
+  postPatch = ''
+    substituteInPlace tests/utils.rs --replace-fail \
+      'target/debug' "target/$(rustc -vV | sed -n 's|host: ||p')/debug"
+  '';
+
   meta = with lib; {
     description = "Log file highlighter";
     homepage = "https://github.com/bensadeh/tailspin";
