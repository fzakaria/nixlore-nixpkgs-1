From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] firefox: also copy any embedded *.app bundles on Darwin
Date: Thu, 30 Jan 2025 01:41:22 +0000
Message-ID: <377863.patch.2c5b25312aca@nixpkgs.nixlore.dev>
In-Reply-To: <377863@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863/commits/2c5b25312aca35125bf7ebe6fcafb6988351e92b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, plugin-container fails to start.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 .../networking/browsers/firefox/wrapper.nix            | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index 5aebff66b1f4..bd28a3abdd12 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -323,14 +323,22 @@ let
         cd "$out"
 
       '' + lib.optionalString isDarwin ''
+        cd "${appPath}"
+
         # These files have to be copied and not symlinked, otherwise tabs crash.
         # Maybe related to how omni.ja file is mmapped into memory. See:
         # https://github.com/mozilla/gecko-dev/blob/b1662b447f306e6554647914090d4b73ac8e1664/modules/libjar/nsZipArchive.cpp#L204
-        cd "${appPath}"
         for file in $(find . -type l -name "omni.ja"); do
           rm "$file"
           cp "${browser}/${appPath}/$file" "$file"
         done
+
+        # Copy any embedded .app directories; plugin-container fails to start otherwise.
+        for dir in $(find . -type d -name '*.app'); do
+          rm -r "$dir"
+          cp -r "${browser}/${appPath}/$dir" "$dir"
+        done
+
         cd ..
 
       '' + ''
