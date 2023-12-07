From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] pcsctools: add passthru.updateScript
Date: Thu, 07 Dec 2023 19:27:13 +0000
Message-ID: <272745.patch.b99682e31bbe@nixpkgs.nixlore.dev>
In-Reply-To: <272745@nixpkgs.nixlore.dev>
References: <272745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272745/commits/b99682e31bbecec31019fb762755ee7c656de339
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsctools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/pcsctools/default.nix b/pkgs/tools/security/pcsctools/default.nix
index 7aadeb5c02b8..04030f36f100 100644
--- a/pkgs/tools/security/pcsctools/default.nix
+++ b/pkgs/tools/security/pcsctools/default.nix
@@ -10,6 +10,7 @@
 , wget
 , coreutils
 , perlPackages
+, nix-update-script
 }:
 
 stdenv.mkDerivation rec {
@@ -47,6 +48,8 @@ stdenv.mkDerivation rec {
     install -Dm444 -t $out/share/pcsc smartcard_list.txt
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Tools used to test a PC/SC driver, card or reader";
     homepage = "https://pcsc-tools.apdu.fr/";
