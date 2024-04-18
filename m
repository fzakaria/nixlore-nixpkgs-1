From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] handheld-daemon-ui: fix desktop item category
Date: Thu, 18 Apr 2024 10:40:36 +0000
Message-ID: <305027.patch.1843526bfdf5@nixpkgs.nixlore.dev>
In-Reply-To: <305027@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027/commits/1843526bfdf5b5015ab9a070cfad122ec4cfb290
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon-ui/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/handheld-daemon-ui/package.nix b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
index 028ceeb58f05..1aa8266ece44 100644
--- a/pkgs/by-name/ha/handheld-daemon-ui/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon-ui/package.nix
@@ -23,7 +23,8 @@ appimageTools.wrapType2 {
     mkdir -p $out/share/applications
     substitute ${extractedFiles}/hhd-ui.desktop \
       $out/share/applications/hhd-ui.desktop \
-      --replace-fail "Exec=AppRun" "Exec=hhd-ui"
+      --replace-fail "Exec=AppRun" "Exec=hhd-ui" \
+      --replace-fail "Categories=game;" "Categories=Game;"
     cp ${extractedFiles}/usr/share/icons $out/share -r
   '';
 
