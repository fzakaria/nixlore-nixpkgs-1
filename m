From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] google-chrome: rm google-chrome.desktop
Date: Sun, 18 May 2025 09:30:16 +0000
Message-ID: <408304.patch.bd3f1f8e9366@nixpkgs.nixlore.dev>
In-Reply-To: <408304@nixpkgs.nixlore.dev>
References: <408304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408304/commits/bd3f1f8e9366813150cab350fd360312af3229f6
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

com.google.Chrome.desktop is better as it has the same content, while
matching the application ID used by XDG desktop portal.
---
 pkgs/by-name/go/google-chrome/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 1138f7e9e390..26e0fc67f765 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -227,8 +227,8 @@ let
         --replace-fail 'CHROME_WRAPPER' 'WRAPPER'
       substituteInPlace $out/share/applications/com.google.Chrome.desktop \
         --replace-fail /usr/bin/google-chrome-$dist $exe
-      substituteInPlace $out/share/applications/google-$appname.desktop \
-        --replace-fail /usr/bin/google-chrome-$dist $exe
+      # duplicate of com.google.Chrome.desktop
+      rm $out/share/applications/google-$appname.desktop
       substituteInPlace $out/share/gnome-control-center/default-apps/google-$appname.xml \
         --replace-fail /opt/google/$appname/google-$appname $exe
       substituteInPlace $out/share/menu/google-$appname.menu \
