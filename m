From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] icmake: patch example shebangs
Date: Sat, 05 Dec 2026 19:39:42 +0000
Message-ID: <598075.patch.95bf5612c225@nixpkgs.nixlore.dev>
In-Reply-To: <598075@nixpkgs.nixlore.dev>
References: <598075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598075/commits/95bf5612c2251f27016a2e449522a8f12a735eab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icmake/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ic/icmake/package.nix b/pkgs/by-name/ic/icmake/package.nix
index 6c870a6e5172..8481b953e8b1 100644
--- a/pkgs/by-name/ic/icmake/package.nix
+++ b/pkgs/by-name/ic/icmake/package.nix
@@ -38,6 +38,10 @@ stdenv.mkDerivation (finalAttrs: {
     ./icm_bootstrap x
   '';
 
+  postFixup = ''
+    HOST_PATH=$out/bin patchShebangs --host $out/share/doc/icmake-doc/examples
+  '';
+
   installPhase = ''
     ./icm_install all /
 
