From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localsend: fix window visibility
Date: Mon, 14 Oct 2024 17:23:05 +0000
Message-ID: <348579.patch.98a18e8bd005@nixpkgs.nixlore.dev>
In-Reply-To: <348579@nixpkgs.nixlore.dev>
References: <348579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348579/commits/98a18e8bd005f6003686ca26e8223c8761b2322d
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localsend/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
index 46715ac5e849..cef477ab1830 100644
--- a/pkgs/by-name/lo/localsend/package.nix
+++ b/pkgs/by-name/lo/localsend/package.nix
@@ -39,6 +39,11 @@ let
 
     buildInputs = [ libayatana-appindicator ];
 
+    postUnpack = ''
+      substituteInPlace $sourceRoot/linux/my_application.cc \
+        --replace-fail "gtk_widget_realize(GTK_WIDGET(window))" "gtk_widget_show(GTK_WIDGET(window))"
+    '';
+
     postInstall = ''
       for s in 32 128 256 512; do
         d=$out/share/icons/hicolor/''${s}x''${s}/apps
