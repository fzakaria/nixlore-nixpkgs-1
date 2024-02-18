From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.RccppCGAL: fixed build
Date: Sun, 18 Feb 2024 16:29:02 +0000
Message-ID: <289775.patch.1c29e8e6a075@nixpkgs.nixlore.dev>
In-Reply-To: <289775@nixpkgs.nixlore.dev>
References: <289775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289775/commits/1c29e8e6a0754def8380e6dea4a614e26258003c
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2082dff7a3a5..9fd7b0dcc258 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1029,6 +1029,10 @@ let
       preConfigure = "patchShebangs configure";
     });
 
+    RcppCGAL = old.RcppCGAL.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
    gmailr = old.gmailr.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
