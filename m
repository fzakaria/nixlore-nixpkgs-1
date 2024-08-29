From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwarden-desktop: ensure no unfree source is used
Date: Thu, 29 Aug 2024 02:24:05 +0000
Message-ID: <338082.patch.3fda3e130ecd@nixpkgs.nixlore.dev>
In-Reply-To: <338082@nixpkgs.nixlore.dev>
References: <338082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338082/commits/3fda3e130ecdae87bfb2b2e0ee7a9e6a3c1f5b6e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e91e3c03069b6ce56dd94d87ce2c69728d21fc99)
---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 94f8021b3543..ec7a96cda087 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -41,6 +41,11 @@ in buildNpmPackage rec {
     ./electron-builder-package-lock.patch
   ];
 
+  postPatch = ''
+    # remove code under unfree license
+    rm -r bitwarden_license
+  '';
+
   nodejs = nodejs_20;
 
   makeCacheWritable = true;
