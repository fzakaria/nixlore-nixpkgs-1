From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltwheelconf: drop
Date: Wed, 07 May 2025 17:15:47 +0000
Message-ID: <404985.patch.cd92df7002e7@nixpkgs.nixlore.dev>
In-Reply-To: <404985@nixpkgs.nixlore.dev>
References: <404985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404985/commits/cd92df7002e76d5657d6c5800ebe285482f616a0
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is gone, the code was ancient and the readme contained a message stating that all wheels are now (13 years ago) supported directly by the kernel
---
 pkgs/by-name/lt/ltwheelconf/package.nix | 36 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/lt/ltwheelconf/package.nix

diff --git a/pkgs/by-name/lt/ltwheelconf/package.nix b/pkgs/by-name/lt/ltwheelconf/package.nix
deleted file mode 100644
index fef9f7445b81..000000000000
--- a/pkgs/by-name/lt/ltwheelconf/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  libusb1,
-  pkg-config,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "ltwheelconf";
-  version = "0.2.7";
-
-  src = fetchFromGitHub {
-    owner = "thk";
-    repo = "ltwheelconf";
-    rev = "df55451f059d593b0259431662612ab5c2bef859";
-    sha256 = "1fsz7k73yln987gcx1jvb5irxfbp1x2c457a60a8yap27nkp5y2w";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ libusb1 ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp ltwheelconf $out/bin
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/thk/LTWheelConf";
-    description = "Logitech wheels configuration tool";
-    license = licenses.gpl3;
-    maintainers = [ maintainers.ebzzry ];
-    platforms = platforms.linux;
-    mainProgram = "ltwheelconf";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ca3b4c3a7efe..0ac8fb0d20e8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1104,6 +1104,7 @@ mapAliases {
   loc = throw "'loc' has been removed due to lack of upstream maintenance. Consider 'tokei' as an alternative."; # Added 2025-01-25
   loco-cli = loco; # Added 2025-02-24
   loop = throw "'loop' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
+  ltwheelconf = throw "'ltwheelconf' has been removed because it is obsolete"; # Added 2025-05-07
   luna-icons = throw "luna-icons has been removed as it was removed upstream"; # Added 2024-10-29
   lucene = throw "lucene has been removed since it was both wildly out of date and was not even built properly for 4 years"; # Added 2025-04-10
   lv_img_conv = throw "'lv_img_conv' has been removed from nixpkgs as it is broken"; # Added 2024-06-18
