From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] pcsclite: add passthru.updateScript
Date: Wed, 06 Dec 2023 18:24:45 +0000
Message-ID: <272529.patch.e182281c206d@nixpkgs.nixlore.dev>
In-Reply-To: <272529@nixpkgs.nixlore.dev>
References: <272529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272529/commits/e182281c206d210a7ba13ad54b677775985e339d
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsclite/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index a4ae25715c3f..aae0c3dec11b 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -10,6 +10,7 @@
 , polkit
 , systemdLibs
 , IOKit
+, gitUpdater
 , pname ? "pcsclite"
 , polkitSupport ? false
 }:
@@ -63,6 +64,10 @@ stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.isDarwin [ IOKit ]
     ++ lib.optionals polkitSupport [ dbus polkit ];
 
+  passthru.updateScript = gitUpdater {
+    url = "https://salsa.debian.org/rousseau/PCSC.git";
+  };
+
   meta = with lib; {
     description = "Middleware to access a smart card using SCard API (PC/SC)";
     homepage = "https://pcsclite.apdu.fr/";
