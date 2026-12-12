From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] deheader: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:19:41 +0000
Message-ID: <601257.patch.1153e25b8202@nixpkgs.nixlore.dev>
In-Reply-To: <601257@nixpkgs.nixlore.dev>
References: <601257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601257/commits/1153e25b82023e4e433018648024045754e073ec
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deheader/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deheader/package.nix b/pkgs/by-name/de/deheader/package.nix
index 28f0b2a1effd..57608d6b686a 100644
--- a/pkgs/by-name/de/deheader/package.nix
+++ b/pkgs/by-name/de/deheader/package.nix
@@ -23,12 +23,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-RaWU6075PvgxbsH1+Lt/CEDAcl9Vx6kxcZAA/A/Af4o=";
   };
 
-  buildInputs = [ python3 ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    python3 # Shebang of deheader
+  ];
 
   nativeBuildInputs = [
     xmlto
     docbook-xsl-nons
     installShellFiles
+    python3 # Runs ./deheader in checkPhase
   ];
 
   # With upstream Makefile, xmlto is called without "--skip-validation". It
