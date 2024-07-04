From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dmd: expose dmdBootstrap in passthru
Date: Thu, 04 Jul 2024 21:22:43 +0000
Message-ID: <324679.patch.a5ec69691d7f@nixpkgs.nixlore.dev>
In-Reply-To: <324679@nixpkgs.nixlore.dev>
References: <324679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324679/commits/a5ec69691d7f404f3fb85edfae6c8dc6b7c4555e
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmd/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/dm/dmd/generic.nix b/pkgs/by-name/dm/dmd/generic.nix
index 3defc1993f92..9a1368973db0 100644
--- a/pkgs/by-name/dm/dmd/generic.nix
+++ b/pkgs/by-name/dm/dmd/generic.nix
@@ -208,6 +208,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   disallowedReferences = [ dmdBootstrap ];
 
+  passthru = {
+    inherit dmdBootstrap;
+  };
+
   meta = with lib; {
     description = "Official reference compiler for the D language";
     homepage = "https://dlang.org/";
