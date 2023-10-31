From: "IogaMaster" <iogamastercode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wifi4wofi: Init at unstable-2023-08-24
Date: Tue, 31 Oct 2023 03:35:17 +0000
Message-ID: <264511.patch.ac16795ebb08@nixpkgs.nixlore.dev>
In-Reply-To: <264511@nixpkgs.nixlore.dev>
References: <264511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264511/commits/ac16795ebb081725935707e9a2fcbc8e5456c98c
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #264009
---
 pkgs/applications/misc/wifi4wofi/default.nix | 37 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/misc/wifi4wofi/default.nix

diff --git a/pkgs/applications/misc/wifi4wofi/default.nix b/pkgs/applications/misc/wifi4wofi/default.nix
new file mode 100644
index 000000000000..a3cf5395a38d
--- /dev/null
+++ b/pkgs/applications/misc/wifi4wofi/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, iw
+, networkmanager
+, wofi
+, yad
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wifi4wofi";
+  version = "unstable-2023-08-24";
+
+  src = fetchFromGitHub {
+    owner = "fearlessgeekmedia";
+    repo = "wifi4wofi";
+    rev = "03f809a14fdf10acaeb56b09e3fa2e3bf1fd6200";
+    hash = "sha256-a3nLCYZhXcW9dKdPUBp7z98tM7jaCSk1AaebfIde2tg=";
+  };
+
+  buildInputs = [ iw networkmanager wofi yad ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $src/${pname} $out/bin/${pname}
+  '';
+
+  meta = with lib; {
+    description = "A fork of wofi-wifi-menu. A wifi menu for wofi";
+    homepage = "https://github.com/fearlessgeekmedia/wifi4wofi";
+    changelog = "https://github.com/fearlessgeekmedia/wifi4wofi/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ];
+    mainProgram = "wifi4wofi";
+    inherit (wofi.meta) platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18e843038e0a..73aca4ef3d2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36514,6 +36514,8 @@ with pkgs;
 
   wofi-emoji = callPackage ../applications/misc/wofi-emoji { };
 
+  wifi4wofi = callPackage ../applications/misc/wifi4wofi { };
+
   cl-wordle = callPackage ../games/cl-wordle { };
 
   wordbook = callPackage ../applications/misc/wordbook { };
