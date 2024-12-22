From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vikunja: add patches for 0.24.6 security fixes
Date: Sun, 22 Dec 2024 21:59:29 +0000
Message-ID: <367474.patch.5756b408b241@nixpkgs.nixlore.dev>
In-Reply-To: <367474@nixpkgs.nixlore.dev>
References: <367474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367474/commits/5756b408b24120cf16a6d278a384cc4a8ddffe4c
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://vikunja.io/changelog/vikunja-v0.24.6-was-released
---
 pkgs/by-name/vi/vikunja/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/vi/vikunja/package.nix b/pkgs/by-name/vi/vikunja/package.nix
index 4fc90560e1d7..8ec216b9640a 100644
--- a/pkgs/by-name/vi/vikunja/package.nix
+++ b/pkgs/by-name/vi/vikunja/package.nix
@@ -36,6 +36,12 @@ let
       url = "https://github.com/go-vikunja/vikunja/commit/3659b7b58d4405452f3e806e12b0e3dfb4577503.patch";
       hash = "sha256-1TQFe1N3/gwbamN5ZzKgP04oRbx5x+Tlmrt8H7V/Q2A=";
     })
+    # security patch from 0.24.6
+    (fetchpatch {
+      name = "security-export-only-update-current-user-export-file-id.patch";
+      url = "https://github.com/go-vikunja/vikunja/commit/d47555e3c22108747bd45a5d142da5a47b98bb3f.patch";
+      hash = "sha256-/pvz3dgs07BVkhvks/yvdCnBduC03c+pjrK5iEmVdUA=";
+    })
   ];
 
   frontend = stdenv.mkDerivation (finalAttrs: {
