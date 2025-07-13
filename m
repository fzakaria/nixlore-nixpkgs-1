From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wip
Date: Sun, 13 Jul 2025 20:45:45 +0000
Message-ID: <424913.patch.b7a47f2c924f@nixpkgs.nixlore.dev>
In-Reply-To: <424913@nixpkgs.nixlore.dev>
References: <424913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424913/commits/b7a47f2c924f2749ef928b60bf9195fa345f4df0
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index d7f4145ed3b9..8fc8dc34c2c3 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -643,6 +643,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 
         # Use a full Python for the bootstrap. This allows Meson to be built in stage 1 and makes it easier to build
         # packages that have Python dependencies.
+        python3Packages = self.python3.pkgs;
         python3 = self.python3-bootstrap;
         python3-bootstrap = super.python3.override {
           self = self.python3-bootstrap;
@@ -650,8 +651,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           enableLTO = false;
         };
 
-        scons = super.scons.override { python3Packages = self.python3.pkgs; };
-
         xar = super.xarMinimal;
 
         darwin = super.darwin.overrideScope (
