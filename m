From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monitor: Fix build with Vala 0.56.18
Date: Tue, 10 Jun 2025 15:06:51 +0000
Message-ID: <415605.patch.504df44a125e@nixpkgs.nixlore.dev>
In-Reply-To: <415605@nixpkgs.nixlore.dev>
References: <415605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415605/commits/504df44a125e08ee69cfab05c753e1244cb11261
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

error: Compact class `Monitor.HwmonTemperature' cannot inherit from non-compact class `GLib.Object'
(cherry picked from commit 9bb3569e1813eab98c5d36e2ac7842f0e5804689)
---
 pkgs/applications/system/monitor/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/system/monitor/default.nix b/pkgs/applications/system/monitor/default.nix
index d949ab2eb1f8..5115a6e12d72 100644
--- a/pkgs/applications/system/monitor/default.nix
+++ b/pkgs/applications/system/monitor/default.nix
@@ -84,6 +84,12 @@ stdenv.mkDerivation rec {
     substituteInPlace meson.build --replace \
       "meson.get_compiler('c').find_library('libcurl', dirs: vapidir)" \
       "meson.get_compiler('c').find_library('libcurl', dirs: '${curl.out}/lib')"
+
+    # Fix build with Vala 0.56.18
+    # https://github.com/elementary/monitor/issues/444
+    for i in $(find src/Resources -type f -name "*.vala"); do
+      substituteInPlace $i --replace-warn "[Compact]" ""
+    done
   '';
 
   passthru = {
