From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] qdmr: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:56:11 +0000
Message-ID: <601289.patch.d93477169115@nixpkgs.nixlore.dev>
In-Reply-To: <601289@nixpkgs.nixlore.dev>
References: <601289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601289/commits/d934771691159a8f76f3860d77240ff771fa46e3
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdmr/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qd/qdmr/package.nix b/pkgs/by-name/qd/qdmr/package.nix
index 851bda8c8b00..764022e090cd 100644
--- a/pkgs/by-name/qd/qdmr/package.nix
+++ b/pkgs/by-name/qd/qdmr/package.nix
@@ -27,16 +27,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-RFGjL31o+aiy7O7UgZWjGSMBqG97b5BtwVr6HQD3Ioo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     kdePackages.wrapQtAppsHook
     installShellFiles
+    librsvg # rsvg-convert
+    libxslt # xsltproc
   ];
 
   buildInputs = [
-    librsvg
     libusb1
-    libxslt
     kdePackages.qtlocation
     kdePackages.qtmultimedia
     kdePackages.qtserialport
