From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: skip tests that are failing on macOS 15.4
Date: Tue, 08 Apr 2025 16:51:22 +0000
Message-ID: <397172.patch.bb11d476f50a@nixpkgs.nixlore.dev>
In-Reply-To: <397172@nixpkgs.nixlore.dev>
References: <397172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397172/commits/bb11d476f50aa93f4129bbdc58cb004bbc601971
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/nodejs.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 6155ce4d4f9d..4362164664cf 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -429,6 +429,12 @@ let
                 "test-macos-app-sandbox"
                 "test-os"
                 "test-os-process-priority"
+
+                # Debugger tests failing on macOS 15.4
+                "test-debugger-extract-function-name"
+                "test-debugger-random-port-with-inspect-port"
+                "test-debugger-launch"
+                "test-debugger-pid"
               ]
               ++ lib.optionals (stdenv.buildPlatform.isDarwin && stdenv.buildPlatform.isx86_64) [
                 # These tests fail on x86_64-darwin (even without sandbox).
