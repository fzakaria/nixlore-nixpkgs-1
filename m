From: "Zitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-terminal-exec: 0.10.0 -> 0.10.1
Date: Wed, 24 Jul 2024 21:57:54 +0000
Message-ID: <329743.patch.e1bd3a50a35b@nixpkgs.nixlore.dev>
In-Reply-To: <329743@nixpkgs.nixlore.dev>
References: <329743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329743/commits/e1bd3a50a35bfcd9fe9d5fe70daa5b1848df8a82
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-terminal-exec/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xd/xdg-terminal-exec/package.nix b/pkgs/by-name/xd/xdg-terminal-exec/package.nix
index c9fb7203282e..b1823d2fcf40 100644
--- a/pkgs/by-name/xd/xdg-terminal-exec/package.nix
+++ b/pkgs/by-name/xd/xdg-terminal-exec/package.nix
@@ -3,22 +3,31 @@
   stdenvNoCC,
   fetchFromGitHub,
   dash,
+  scdoc,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xdg-terminal-exec";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "Vladimir-csp";
     repo = "xdg-terminal-exec";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-u/BYhae6xf5rVhYi8uPxZeQTN7skjLbmOC8xoDcUDQk=";
+    hash = "sha256-bZsyHv4qbL3pdx5gW1sPG/vn6luKG1mvgR4ZmzYDDwE=";
   };
 
-  dontBuild = true;
+  nativeBuildInputs = [ scdoc ];
+
+  buildPhase = ''
+    runHook preBuild
+    scdoc < xdg-terminal-exec.1.scd > xdg-terminal-exec.1
+    runHook postBuild
+  '';
+
   installPhase = ''
     runHook preInstall
     install -Dm555 xdg-terminal-exec -t $out/bin
+    install -Dm444 xdg-terminal-exec.1 -t $out/share/man/man1
     runHook postInstall
   '';
 
