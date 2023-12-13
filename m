From: "Dustin Lyons" <dustin@dlyons.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feather-font: init
Date: Wed, 13 Dec 2023 20:08:41 +0000
Message-ID: <274054.patch.79f17cf2c194@nixpkgs.nixlore.dev>
In-Reply-To: <274054@nixpkgs.nixlore.dev>
References: <274054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274054/commits/79f17cf2c194cdfb6379daf061b2e7630ebd63d1
X-GitHub-Login: dustinlyons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/feather-font/default.nix | 29 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/data/fonts/feather-font/default.nix

diff --git a/pkgs/data/fonts/feather-font/default.nix b/pkgs/data/fonts/feather-font/default.nix
new file mode 100644
index 000000000000..ae5402784869
--- /dev/null
+++ b/pkgs/data/fonts/feather-font/default.nix
@@ -0,0 +1,29 @@
+{ lib, fetchzip }:
+let
+  version = "1.0";
+  pname = "feather-font";
+in
+fetchzip {
+  name = "${pname}-${version}";
+  url = "https://github.com/dustinlyons/feather-font/archive/refs/tags/${version}.zip";
+
+  postFetch = ''
+    mkdir -p $out/share/fonts/truetype
+    unzip -D -j /build/${version}.zip  ${pname}-${version}/feather.ttf -d $out/share/fonts/truetype/
+  '';
+
+  sha256 = "1rdq37bk81k7h7bsdg26djldg0wfgzqhwsqy2y5akp9wh1r76g7b"
+
+  meta = with lib; {
+    homepage = "https://www.feathericons.com/";
+    description = "Set of font icons from the open source collection Feather Icons";
+    version = version;
+    longDescription = ''
+      Installs a TTF font: feather
+      Fonts provided by https://www.feathericons.com
+    '';
+    license = licenses.mit;
+    maintainers = [ maintainers.dlyons ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47fb24617d1f..9c4d87bea6e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29314,6 +29314,8 @@ with pkgs;
 
   faba-mono-icons = callPackage ../data/icons/faba-mono-icons { };
 
+  feather-font = callPackage ../data/fonts/feather-font { };
+
   ferrum = callPackage ../data/fonts/ferrum { };
 
   fg-virgil = callPackage ../data/fonts/fg-virgil { };
