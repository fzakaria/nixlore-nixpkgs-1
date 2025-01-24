From: "stereomato" <stereomato@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wike: fix gnome shell search integration
Date: Fri, 24 Jan 2025 03:08:50 +0000
Message-ID: <376292.patch.e77816dadf15@nixpkgs.nixlore.dev>
In-Reply-To: <376292@nixpkgs.nixlore.dev>
References: <376292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376292/commits/e77816dadf154bf7bad4c606c62435379c29d03d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wike/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wike/package.nix b/pkgs/by-name/wi/wike/package.nix
index 130c0bd46ebb..b0d3b20acf57 100644
--- a/pkgs/by-name/wi/wike/package.nix
+++ b/pkgs/by-name/wi/wike/package.nix
@@ -57,10 +57,11 @@ python3.pkgs.buildPythonApplication rec {
 
   # prevent double wrapping
   dontWrapGApps = true;
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
 
+  postFixup = ''
     patchShebangs --update $out/share/wike/wike-sp
+    wrapPythonProgramsIn "$out/share/wike" "$out $pythonPath"
   '';
 
   passthru = {
