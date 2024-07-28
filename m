From: "mf81234" <mafrye5853@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sleek-grub-theme: unstable-2022-06-04 -> unstable-2024-06-16
Date: Sun, 28 Jul 2024 13:51:08 +0000
Message-ID: <330654.patch.cdaddc06aa9e@nixpkgs.nixlore.dev>
In-Reply-To: <330654@nixpkgs.nixlore.dev>
References: <330654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330654/commits/cdaddc06aa9ee6e5799f37fc5483ca965ca70fd1
X-GitHub-Login: mf81234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/sleek-grub-theme/package.nix | 25 ++++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sl/sleek-grub-theme/package.nix b/pkgs/by-name/sl/sleek-grub-theme/package.nix
index efeb01e4d812..dd5d7501cfa5 100644
--- a/pkgs/by-name/sl/sleek-grub-theme/package.nix
+++ b/pkgs/by-name/sl/sleek-grub-theme/package.nix
@@ -1,23 +1,38 @@
 { lib
 , stdenv
 , fetchFromGitHub
+, fetchpatch2
 , withBanner ? "Grub Bootloader" # use override to specify your own banner text
-, withStyle ? "white" # use override to specify one of "dark" / "orange" / "bigSur"
+, withStyle ? "light" # use override to specify one of "dark" / "orange" / "bigSur"
 }:
 
-assert builtins.any (s: withStyle == s) ["white" "dark" "orange" "bigSur"];
+assert builtins.any (s: withStyle == s) ["light" "dark" "orange" "bigSur"];
 
 stdenv.mkDerivation {
   pname = "sleek-grub-theme";
-  version = "unstable-2022-06-04";
+  version = "unstable-2024-06-16";
 
   src = fetchFromGitHub ({
     owner = "sandesh236";
     repo = "sleek--themes";
-    rev = "981326a8e35985dc23f1b066fdbe66ff09df2371";
-    hash = "sha256-yD4JuoFGTXE/aI76EtP4rEWCc5UdFGi7Ojys6Yp8Z58=";
+    rev = "0a680163a0711c4ed23d5d3b1b9a0f67115cb6d8";
+    hash = "sha256-bof/4Ab9XmhlG7kRQfVGzsyClAW2bctHn4kdcIJox9o=";
   });
 
+  # Rename patches broken. This fix comes from luochen1990
+  # See https://github.com/sandesh236/sleek--themes/pull/25
+  prePatch = ''
+    mv 'Sleek theme-white'/sleek/icons/* 'Sleek theme-light'/sleek/icons/
+  '';
+
+  patches = [
+    (fetchpatch2 {
+      name = "fix-bigSur-typo.patch";
+      url = "https://github.com/sandesh236/sleek--themes/commit/58097d7ca3d6c2cac4e6faf461fbee38986e8d2d.patch";
+      hash = "sha256-lIa4MFG3txgGlv1vRg9U6bCR6Pe4qpKobLTNGx+243U=";
+    })
+  ];
+
   installPhase = ''
     runHook preInstall
 
