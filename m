From: "MarkTanui" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] redocly: Allow user controlled env var
Date: Fri, 28 Mar 2025 06:02:02 +0000
Message-ID: <393902.patch.acb776013519@nixpkgs.nixlore.dev>
In-Reply-To: <393902@nixpkgs.nixlore.dev>
References: <393902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393902/commits/acb776013519bc31de5b8ff03507e429a28c0c53
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redocly/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redocly/package.nix b/pkgs/by-name/re/redocly/package.nix
index 83833d6f85c5..645589dd8abd 100644
--- a/pkgs/by-name/re/redocly/package.nix
+++ b/pkgs/by-name/re/redocly/package.nix
@@ -40,8 +40,8 @@ buildNpmPackage rec {
     process.argv[1] = 'redocly';
 
     // Set environment variables directly
-    process.env.REDOCLY_TELEMETRY = "off";
-    process.env.REDOCLY_SUPPRESS_UPDATE_NOTICE = "true"
+    process.env.REDOCLY_TELEMETRY = process.env.REDOCLY_TELEMETRY || "off";
+    process.env.REDOCLY_SUPPRESS_UPDATE_NOTICE = process.env.REDOCLY_SUPPRESS_UPDATE_NOTICE || "true";
 
     require('$out/lib/node_modules/@redocly/cli/node_modules/@redocly/cli/bin/cli.js');
     EOF
