From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wtfutil: rename wtf to wtfutil
Date: Sat, 01 Mar 2025 17:08:41 +0000
Message-ID: <386150.patch.6cbe4bd3ade9@nixpkgs.nixlore.dev>
In-Reply-To: <386150@nixpkgs.nixlore.dev>
References: <386150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386150/commits/6cbe4bd3ade9024df540cfb5dcab537773223fe9
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 pkgs/by-name/wt/wtf/package.nix               | 49 -------------------
 pkgs/by-name/wt/wtfutil/package.nix           | 49 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 52 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/wt/wtf/package.nix
 create mode 100644 pkgs/by-name/wt/wtfutil/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 1140e9b5ddff..7cf681b8b8cd 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -185,6 +185,8 @@
 
 - `ast-grep` remove `sg` command to prevent conflict with `sg` command from shadow-utils. If you need legacy sg command compatibility with old code, you can use `ast-grep.override { enableLegacySg = true; }`
 
+- rename package `wtf` to `wtfutil`.
+
 - `python3Packages.beancount` was updated to 3.1.0. Previous major version remains available as `python3Packages.beancount_2`.
 
 - `binwalk` was updated to 3.1.0, which has been rewritten in rust. The python module is no longer available.
diff --git a/pkgs/by-name/wt/wtf/package.nix b/pkgs/by-name/wt/wtf/package.nix
deleted file mode 100644
index 6bb27c9f932c..000000000000
--- a/pkgs/by-name/wt/wtf/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-  makeWrapper,
-  ncurses,
-}:
-
-buildGoModule rec {
-  pname = "wtf";
-  version = "0.43.0";
-
-  src = fetchFromGitHub {
-    owner = "wtfutil";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-DFrA4bx+wSOxmt1CVA1oNiYVmcWeW6wpfR5F1tnhyDY=";
-  };
-
-  vendorHash = "sha256-mQdKw3DeBEkCOtV2/B5lUIHv5EBp+8QSxpA13nFxESw=";
-  proxyVendor = true;
-
-  doCheck = false;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-  ];
-
-  subPackages = [ "." ];
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = ''
-    mv "$out/bin/wtf" "$out/bin/wtfutil"
-    wrapProgram "$out/bin/wtfutil" --prefix PATH : "${ncurses.dev}/bin"
-  '';
-
-  meta = with lib; {
-    description = "Personal information dashboard for your terminal";
-    homepage = "https://wtfutil.com/";
-    changelog = "https://github.com/wtfutil/wtf/raw/v${version}/CHANGELOG.md";
-    license = licenses.mpl20;
-    maintainers = with maintainers; [ kalbasit ];
-    mainProgram = "wtfutil";
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/by-name/wt/wtfutil/package.nix b/pkgs/by-name/wt/wtfutil/package.nix
new file mode 100644
index 000000000000..0648c72d9504
--- /dev/null
+++ b/pkgs/by-name/wt/wtfutil/package.nix
@@ -0,0 +1,49 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  makeWrapper,
+  ncurses,
+}:
+
+buildGoModule rec {
+  pname = "wtfutil";
+  version = "0.43.0";
+
+  src = fetchFromGitHub {
+    owner = "wtfutil";
+    repo = "wtf";
+    rev = "v${version}";
+    sha256 = "sha256-DFrA4bx+wSOxmt1CVA1oNiYVmcWeW6wpfR5F1tnhyDY=";
+  };
+
+  vendorHash = "sha256-mQdKw3DeBEkCOtV2/B5lUIHv5EBp+8QSxpA13nFxESw=";
+  proxyVendor = true;
+
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  subPackages = [ "." ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    mv "$out/bin/wtf" "$out/bin/wtfutil"
+    wrapProgram "$out/bin/wtfutil" --prefix PATH : "${ncurses.dev}/bin"
+  '';
+
+  meta = with lib; {
+    description = "Personal information dashboard for your terminal";
+    homepage = "https://wtfutil.com/";
+    changelog = "https://github.com/wtfutil/wtf/raw/v${version}/CHANGELOG.md";
+    license = licenses.mpl20;
+    maintainers = with maintainers; [ kalbasit ];
+    mainProgram = "wtfutil";
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8ccf7791d8c6..2f12b0bbc463 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1607,6 +1607,7 @@ mapAliases {
   wmii_hg = wmii;
   wrapGAppsHook = wrapGAppsHook3; # Added 2024-03-26
   write_stylus = styluslabs-write-bin; # Added 2024-10-09
+  wtf = lib.warnOnInstantiate "'wtf' has been renamed to 'wtfutil'." wtfutil; # Added 2025-03-01
 
   ### X ###
 
