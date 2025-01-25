From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] panopticon: remove
Date: Sat, 25 Jan 2025 10:13:48 +0000
Message-ID: <376636.patch.ca27b6276c60@nixpkgs.nixlore.dev>
In-Reply-To: <376636@nixpkgs.nixlore.dev>
References: <376636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376636/commits/ca27b6276c607fa34d964fc1535bf128e997060b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmaintained upstream, broken for more than a year, and lockfile is
too old to use fetchCargoVendor.
---
 pkgs/by-name/pa/panopticon/package.nix | 63 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/pa/panopticon/package.nix

diff --git a/pkgs/by-name/pa/panopticon/package.nix b/pkgs/by-name/pa/panopticon/package.nix
deleted file mode 100644
index 9ed89a80d126..000000000000
--- a/pkgs/by-name/pa/panopticon/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  qt5,
-  git,
-  cmake,
-  pkg-config,
-  makeWrapper,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "panopticon";
-  version = "unstable-20171202";
-
-  src = fetchFromGitHub {
-    owner = "das-labor";
-    repo = pname;
-    rev = "33ffec0d6d379d51b38d6ea00d040f54b1356ae4";
-    sha256 = "1zv87nqhrzsxx0m891df4vagzssj3kblfv9yp7j96dw0vn9950qa";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    makeWrapper
-  ];
-  propagatedBuildInputs = with qt5; [
-    qt5.qtbase
-    qtdeclarative
-    qtsvg
-    qtquickcontrols2
-    qtgraphicaleffects
-    git
-  ];
-
-  dontWrapQtApps = true;
-
-  cargoHash = "sha256-VQG7WTubznDi7trrnZIPB5SLfvYUzWxHh+z9wOdYDG4=";
-  doCheck = false;
-
-  postInstall = ''
-    mkdir -p $out/share/${pname} $out/bin
-    cp -R qml $out/share/${pname}
-    mv $out/bin/${pname} $out/share/${pname}
-    chmod +x $out/share/${pname}
-    makeWrapper $out/share/${pname}/${pname} $out/bin/${pname}
-  '';
-
-  meta = with lib; {
-    description = "Libre cross-platform disassembler";
-    longDescription = ''
-      Panopticon is a cross platform disassembler for reverse
-      engineering written in Rust. It can disassemble AMD64,
-      x86, AVR and MOS 6502 instruction sets and open ELF files.
-      Panopticon comes with Qt GUI for browsing and annotating
-      control flow graphs.
-    '';
-    license = with licenses; [ gpl3 ];
-    maintainers = with maintainers; [ leenaars ];
-    broken = true; # Added 2024-03-16
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..ddb8c8becf21 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1047,6 +1047,7 @@ mapAliases {
   PageEdit = pageedit; # Added 2024-01-21
   p2pvc = throw "p2pvc has been removed as it is unmaintained upstream and depends on OpenCV 2"; # Added 2024-08-20
   packet-cli = throw "'packet-cli' has been renamed to/replaced by 'metal-cli'"; # Converted to throw 2024-10-17
+  panopticon = throw "'panopticon' has been removed because it is unmaintained upstream"; # Added 2025-01-25
   paperoni = throw "paperoni has been removed, because it is unmaintained"; # Added 2024-07-14
   paperless = throw "'paperless' has been renamed to/replaced by 'paperless-ngx'"; # Converted to throw 2024-10-17
   paperless-ng = paperless-ngx; # Added 2022-04-11
