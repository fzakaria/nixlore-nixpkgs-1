From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] naja: Mark broken on Darwin, add temporary note about maintenance
Date: Sat, 27 Jul 2024 11:09:45 +0000
Message-ID: <330385.patch.f728dd56afcc@nixpkgs.nixlore.dev>
In-Reply-To: <330385@nixpkgs.nixlore.dev>
References: <330385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330385/commits/f728dd56afcc6355e50238db7beacb1cd11adb9c
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/naja/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
index 1f724e3c63d6..dd0903a21f29 100644
--- a/pkgs/by-name/na/naja/package.nix
+++ b/pkgs/by-name/na/naja/package.nix
@@ -62,8 +62,12 @@ stdenv.mkDerivation {
     description = "Structural Netlist API (and more) for EDA post synthesis flow development";
     homepage = "https://github.com/najaeda/naja";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = [
+      # maintained by the team working on NGI-supported software, no group for this yet
+    ];
     mainProgram = "naja_edit";
     platforms = lib.platforms.all;
+    # "aligned deallocation function of type [...] is only available on macOS 10.13 or newer" even with 11.0 SDK
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
