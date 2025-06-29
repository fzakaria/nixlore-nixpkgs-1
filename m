From: "Ilya Grigoriev" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unicode-paracode: add test
Date: Sun, 29 Jun 2025 00:05:16 +0000
Message-ID: <420887.patch.71798e6078cf@nixpkgs.nixlore.dev>
In-Reply-To: <420887@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887/commits/71798e6078cf820cd42007fea4ec359b2a4330e6
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-paracode/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
index b41f013b4adb..b3320dfad4f6 100644
--- a/pkgs/by-name/un/unicode-paracode/package.nix
+++ b/pkgs/by-name/un/unicode-paracode/package.nix
@@ -8,6 +8,7 @@
 }:
 
 python3Packages.buildPythonApplication rec {
+  # We want `pname = "unicode"` so that `nix run nixpkgs#unicode-paracode -- z` runs the `unicode` binary.
   pname = "unicode";
   version = "3.2"; # From `debian/changelog` in the repo
   pyproject = true;
@@ -41,6 +42,15 @@ python3Packages.buildPythonApplication rec {
     installManPage paracode.1 unicode.1
   '';
 
+  checkPhase = ''
+    runHook preCheck
+
+    echo Testing: $out/bin/unicode --brief z
+    diff -u <(echo z U+007A LATIN SMALL LETTER Z) <($out/bin/unicode --brief z 2>&1) && echo Success
+
+    runHook postCheck
+  '';
+
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
