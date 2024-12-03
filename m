From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ghostscript: avoid rebuild on Linux for now
Date: Tue, 03 Dec 2024 19:03:09 +0000
Message-ID: <361524.patch.a0f68efd992c@nixpkgs.nixlore.dev>
In-Reply-To: <361524@nixpkgs.nixlore.dev>
References: <361524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361524/commits/a0f68efd992c1cc910f3c5b057d2fdb74400b7e3
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/ghostscript/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
index d47a2b8768b1..5d0b417c9673 100644
--- a/pkgs/misc/ghostscript/default.nix
+++ b/pkgs/misc/ghostscript/default.nix
@@ -142,6 +142,10 @@ stdenv.mkDerivation rec {
     done
   '';
 
+  # FIXME: remove on rebuild
+  dylib_version = if stdenv.isLinux then lib.versions.majorMinor version else null;
+  preFixup = "";
+
   # validate dynamic linkage
   doInstallCheck = true;
   installCheckPhase = ''
