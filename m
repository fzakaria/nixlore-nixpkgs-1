From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cosmic-settings-daemon: install polkit rules
Date: Wed, 25 Sep 2024 20:20:32 +0000
Message-ID: <344518.patch.d046f3e3d9f5@nixpkgs.nixlore.dev>
In-Reply-To: <344518@nixpkgs.nixlore.dev>
References: <344518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344518/commits/d046f3e3d9f5ca4819916aff585af0dc93e0e94d
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cosmic-settings-daemon/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cosmic-settings-daemon/package.nix b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
index 8f261cc76442..f2ddef390d63 100644
--- a/pkgs/by-name/co/cosmic-settings-daemon/package.nix
+++ b/pkgs/by-name/co/cosmic-settings-daemon/package.nix
@@ -37,7 +37,15 @@ rustPlatform.buildRustPackage rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libinput udev ];
+  buildInputs = [
+    libinput
+    udev
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/polkit-1/rules.d
+    cp data/polkit-1/rules.d/*.rules $out/share/polkit-1/rules.d/
+  '';
 
   meta = with lib; {
     homepage = "https://github.com/pop-os/cosmic-settings-daemon";
