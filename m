From: "Milo Moisson" <milomoisson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blueman: only wrap binary once
Date: Sun, 19 May 2024 11:02:07 +0000
Message-ID: <312856.patch.216fc7188952@nixpkgs.nixlore.dev>
In-Reply-To: <312856@nixpkgs.nixlore.dev>
References: <312856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312856/commits/216fc71889527dd889ffbcf5187f5621d2847bc0
X-GitHub-Login: mrnossiom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/bluetooth/blueman/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/bluetooth/blueman/default.nix b/pkgs/tools/bluetooth/blueman/default.nix
index 0266198b1deb..b207fbf2e9b3 100644
--- a/pkgs/tools/bluetooth/blueman/default.nix
+++ b/pkgs/tools/bluetooth/blueman/default.nix
@@ -46,6 +46,12 @@ in stdenv.mkDerivation rec {
     "--suffix PATH ':' ${lib.makeBinPath [ xdg-utils ]}"
   ];
 
+  # We avoid to double wrap original binaries, instead passing directly `gappsWrapperArgs`
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   postFixup = ''
     # This mimics ../../../development/interpreters/python/wrap.sh
     wrapPythonProgramsIn "$out/bin" "$out $pythonPath"
