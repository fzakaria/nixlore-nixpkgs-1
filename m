From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] changelog-d: Document tests and updateScript
Date: Sun, 19 Nov 2023 20:49:53 +0000
Message-ID: <268578.patch.2debce25ef4d@nixpkgs.nixlore.dev>
In-Reply-To: <268578@nixpkgs.nixlore.dev>
References: <268578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268578/commits/2debce25ef4d911c575e85b32c0f99c60ea2534b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb8dafd288ccfffc18ff3b6fd41f01ef896e4039)
---
 pkgs/by-name/ch/changelog-d/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ch/changelog-d/package.nix b/pkgs/by-name/ch/changelog-d/package.nix
index 444e6de23357..2bccb02a2eb2 100644
--- a/pkgs/by-name/ch/changelog-d/package.nix
+++ b/pkgs/by-name/ch/changelog-d/package.nix
@@ -14,7 +14,10 @@ let
 
     version = oldAttrs.version + "-git-${lib.strings.substring 0 7 oldAttrs.src.rev}";
 
+    # nix-shell ./maintainers/scripts/update.nix --argstr package changelog-d
     passthru.updateScript = lib.getExe (callPackage ./updateScript.nix { });
+
+    # nix-build -A changelog-d.tests
     passthru.tests = {
       basic = callPackage ./tests/basic.nix { changelog-d = finalAttrs.finalPackage; };
     };
