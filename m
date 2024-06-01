From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.gpuMagic: fixed build
Date: Sat, 01 Jun 2024 11:09:47 +0000
Message-ID: <316392.patch.dff72aa7654c@nixpkgs.nixlore.dev>
In-Reply-To: <316392@nixpkgs.nixlore.dev>
References: <316392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316392/commits/dff72aa7654c05d802064d2f8aa76b16a8e506bc
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f12bf96a8ee7..e3ed8bc653b3 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1781,6 +1781,10 @@ let
       RGL_USE_NULL = "true";
     });
 
+    gpuMagic = old.gpuMagic.overrideAttrs (_: {
+      hardeningDisable = ["format"];
+    });
+
     Rdisop = old.Rdisop.overrideAttrs (_: {
       hardeningDisable = ["format"];
     });
