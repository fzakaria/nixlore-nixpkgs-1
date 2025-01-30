From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] thunderbird: fix build failure due to different path to omni.ja
Date: Thu, 30 Jan 2025 01:41:21 +0000
Message-ID: <377863.patch.705cea1e5238@nixpkgs.nixlore.dev>
In-Reply-To: <377863@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863/commits/705cea1e5238eab3875b63cf916253c83a7e8bf8
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../networking/browsers/firefox/wrapper.nix          | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 2d704cdddaa0..5aebff66b1f4 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -320,18 +320,20 @@ let
           ln -sfT "$target" "$out/$l"
         done
 
+        cd "$out"
+
       '' + lib.optionalString isDarwin ''
         # These files have to be copied and not symlinked, otherwise tabs crash.
         # Maybe related to how omni.ja file is mmapped into memory. See:
         # https://github.com/mozilla/gecko-dev/blob/b1662b447f306e6554647914090d4b73ac8e1664/modules/libjar/nsZipArchive.cpp#L204
-        for path in "" "browser"; do
-          omniPath="${appPath}/Contents/Resources/$path/"
-          rm "$out/$omniPath/omni.ja"
-          cp "${browser}/$omniPath/omni.ja" "$out/$omniPath/"
+        cd "${appPath}"
+        for file in $(find . -type l -name "omni.ja"); do
+          rm "$file"
+          cp "${browser}/${appPath}/$file" "$file"
         done
+        cd ..
 
       '' + ''
-        cd "$out"
 
         # create the wrapper
 
