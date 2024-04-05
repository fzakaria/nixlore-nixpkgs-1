From: "Sam A. Horvath-Hunt" <hello@samhh.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] turbo: Rewrite wrapper from runCommand to symlinkJoin
Date: Fri, 05 Apr 2024 09:32:40 +0000
Message-ID: <301781.patch.a640f69949b5@nixpkgs.nixlore.dev>
In-Reply-To: <301781@nixpkgs.nixlore.dev>
References: <301781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301781/commits/a640f69949b59e4a4b4aeaebe10824f0228a7df5
X-GitHub-Login: samhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/turbo/wrapper.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/turbo/wrapper.nix b/pkgs/tools/misc/turbo/wrapper.nix
index 1bb5e10f34b6..89551f02da46 100644
--- a/pkgs/tools/misc/turbo/wrapper.nix
+++ b/pkgs/tools/misc/turbo/wrapper.nix
@@ -1,9 +1,16 @@
-{ lib, runCommand, makeWrapper, turbo-unwrapped
+{ lib, symlinkJoin, makeWrapper, turbo-unwrapped
 , disableTelemetry ? true, disableUpdateNotifier ? true }:
 
-runCommand "turbo" { nativeBuildInputs = [ makeWrapper ]; } ''
-  mkdir -p $out/bin
-  makeWrapper ${turbo-unwrapped}/bin/turbo $out/bin/turbo \
-    ${lib.optionalString disableTelemetry "--set TURBO_TELEMETRY_DISABLED 1"} \
-    ${lib.optionalString disableUpdateNotifier "--add-flags --no-update-notifier"}
-''
+symlinkJoin {
+  pname = "turbo";
+  name = "turbo-${turbo-unwrapped.version}";
+  inherit (turbo-unwrapped) version meta;
+  nativeBuildInputs = [ makeWrapper ];
+  paths = [ turbo-unwrapped ];
+  postBuild = ''
+    rm $out/bin/turbo
+    makeWrapper ${turbo-unwrapped}/bin/turbo $out/bin/turbo \
+      ${lib.optionalString disableTelemetry "--set TURBO_TELEMETRY_DISABLED 1"} \
+      ${lib.optionalString disableUpdateNotifier "--add-flags --no-update-notifier"}
+  '';
+}
