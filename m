From: "Fugi" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_22: re-add patch to fix sandboxed builds using gyp on Darwin
Date: Tue, 17 Jun 2025 07:23:18 +0000
Message-ID: <417453.patch.265f3900d035@nixpkgs.nixlore.dev>
In-Reply-To: <417453@nixpkgs.nixlore.dev>
References: <417453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417453/commits/265f3900d0355033bed10d0ca6e281e8ad8600c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f0b3061fe882f4e8264fccbb95aaa43cd429a40c)
---
 pkgs/development/web/nodejs/v22.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
index 462766a97d27..f850d04d575d 100644
--- a/pkgs/development/web/nodejs/v22.nix
+++ b/pkgs/development/web/nodejs/v22.nix
@@ -58,5 +58,15 @@ buildNodejs {
         hash = "sha256-k3h8mPgvaIYGAkGmaL+ix7kUnyLw4/PF7wXMAWrPMXo=";
         revert = true;
       })
+      # Fixes builds with Nix sandbox on Darwin for gyp.
+      # See https://github.com/NixOS/nixpkgs/issues/261820
+      # and https://github.com/nodejs/gyp-next/pull/216
+      (fetchpatch2 {
+        name = "gyp-darwin-sandbox.patch";
+        url = "https://github.com/nodejs/gyp-next/commit/706d04aba5bd18f311dc56f84720e99f64c73466.patch?full_index=1";
+        hash = "sha256-1iyeeAprmWpmLafvOOXW45iZ4jWFSloWJxQ0reAKBOo=";
+        stripLen = 1;
+        extraPrefix = "deps/npm/node_modules/node-gyp/gyp/";
+      })
     ];
 }
