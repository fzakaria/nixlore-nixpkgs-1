From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yubico-pam: drop
Date: Sat, 07 Jun 2025 03:20:27 +0000
Message-ID: <414629.patch.232dae0876ec@nixpkgs.nixlore.dev>
In-Reply-To: <414629@nixpkgs.nixlore.dev>
References: <414629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414629/commits/232dae0876ec02f114a97e57400513bf0ffb561c
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yu/yubico-pam/package.nix | 47 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/yu/yubico-pam/package.nix

diff --git a/pkgs/by-name/yu/yubico-pam/package.nix b/pkgs/by-name/yu/yubico-pam/package.nix
deleted file mode 100644
index 482b27fdebe9..000000000000
--- a/pkgs/by-name/yu/yubico-pam/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  asciidoc,
-  libxslt,
-  docbook_xsl,
-  pam,
-  yubikey-personalization,
-  libyubikey,
-  libykclient,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "yubico-pam";
-  version = "2.27";
-  src = fetchFromGitHub {
-    owner = "Yubico";
-    repo = "yubico-pam";
-    rev = version;
-    sha256 = "0hb773zlf11xz4bwmsqv2mq5d4aq2g0crdr5cp9xwc4ivi5gd4kg";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    asciidoc
-    libxslt
-    docbook_xsl
-  ];
-  buildInputs = [
-    pam
-    yubikey-personalization
-    libyubikey
-    libykclient
-  ];
-
-  meta = with lib; {
-    description = "Yubico PAM module";
-    mainProgram = "ykpamcfg";
-    homepage = "https://developers.yubico.com/yubico-pam";
-    license = licenses.bsd2;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 096df1a9a019..3c2d6af9e37e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2107,6 +2107,7 @@ mapAliases {
   yandex-browser-corporate = throw "'yandex-browser-corporate' has been removed, as it was broken and unmaintained"; # Added 2025-04-17
   youtrack_2022_3 = throw "'youtrack_2022_3' has been removed as it was deprecated. Please update to the 'youtrack' package."; # Added 2024-10-17
   yrd = throw "'yrd' has been removed, as it was broken and unmaintained"; # added 2024-05-27
+  yubico-pam = throw "'yubico-pam' has been removed due to archived upstream. Consider using 'pam_u2f' instead."; # Added 2025-06-07
   yuzu-ea = throw "yuzu-ea has been removed from nixpkgs, as it has been taken down upstream"; # Added 2024-03-04
   yuzu-early-access = throw "yuzu-early-access has been removed from nixpkgs, as it has been taken down upstream"; # Added 2024-03-04
   yuzu = throw "yuzu has been removed from nixpkgs, as it has been taken down upstream"; # Added 2024-03-04
