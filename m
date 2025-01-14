From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic-lineup: fix strictDeps build
Date: Tue, 14 Jan 2025 20:01:03 +0000
Message-ID: <373832.patch.10274ff528a3@nixpkgs.nixlore.dev>
In-Reply-To: <373832@nixpkgs.nixlore.dev>
References: <373832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373832/commits/10274ff528a3de5ecea67a340093ae88945c900a
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sonic-lineup/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/audio/sonic-lineup/default.nix b/pkgs/applications/audio/sonic-lineup/default.nix
index e464c4a00f46..6d41c1cb7abb 100644
--- a/pkgs/applications/audio/sonic-lineup/default.nix
+++ b/pkgs/applications/audio/sonic-lineup/default.nix
@@ -72,10 +72,13 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [
+    capnproto # capnp
     pkg-config
     wrapQtAppsHook
   ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   # comment out the tests
