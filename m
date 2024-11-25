From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quilt: enable strictDeps
Date: Mon, 25 Nov 2024 19:32:50 +0000
Message-ID: <359085.patch.a59fd8c0893d@nixpkgs.nixlore.dev>
In-Reply-To: <359085@nixpkgs.nixlore.dev>
References: <359085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359085/commits/a59fd8c0893d281b1579fde1dadf01774165cc08
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quilt/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/qu/quilt/package.nix b/pkgs/by-name/qu/quilt/package.nix
index 4b7cfb59cf7d..477b4d14bb45 100644
--- a/pkgs/by-name/qu/quilt/package.nix
+++ b/pkgs/by-name/qu/quilt/package.nix
@@ -42,6 +42,14 @@ stdenv.mkDerivation rec {
     unixtools.getopt
   ];
 
+  strictDeps = true;
+
+  configureFlags = [
+    # configure only looks in $PATH by default,
+    # which does not include buildInputs if strictDeps is true
+    "--with-perl=${lib.getExe perl}"
+  ];
+
   postInstall = ''
     wrapProgram $out/bin/quilt --prefix PATH : ${lib.makeBinPath buildInputs}
   '';
