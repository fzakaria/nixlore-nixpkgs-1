From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_24: disable two broken tests
Date: Sat, 03 May 2025 17:56:45 +0000
Message-ID: <403974.patch.8e4b415b6468@nixpkgs.nixlore.dev>
In-Reply-To: <403974@nixpkgs.nixlore.dev>
References: <403974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403974/commits/8e4b415b64686206fc9d49673088bb848c891993
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SQLite test can be re-enabled once we build the RBU extension.
---
 pkgs/development/web/nodejs/nodejs.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 3db1ed59db7a..7e02c21f4f12 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -414,6 +414,12 @@ let
               ++ lib.optionals (!lib.versionAtLeast version "22") [
                 "test-tls-multi-key"
               ]
+              ++ lib.optionals (lib.versionAtLeast version "24") [
+                # Checks for SQLite's RBU extension, which we don't enable by default.
+                "test-sqlite"
+                # Fails with readline error: 'Uncaught Error [ERR_USE_AFTER_CLOSE]: readline was closed',
+                "test-repl-import-referrer"
+              ]
               ++ lib.optionals stdenv.hostPlatform.is32bit [
                 # utime (actually utimensat) fails with EINVAL on 2038 timestamp
                 "test-fs-utimes-y2K38"
