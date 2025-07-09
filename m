From: "goyalyashpal" <yashpalgoyal1304@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] enh: Use fetchFromGitHub.tag
Date: Wed, 09 Jul 2025 06:42:50 +0000
Message-ID: <423710.patch.c8109938d2eb@nixpkgs.nixlore.dev>
In-Reply-To: <423710@nixpkgs.nixlore.dev>
References: <423710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423710/commits/c8109938d2eb40f14d2a21ac93f896fb08c2e0cf
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/theia/package.nix b/pkgs/by-name/th/theia/package.nix
index ca3f38bc00f9..52e5af4895a6 100644
--- a/pkgs/by-name/th/theia/package.nix
+++ b/pkgs/by-name/th/theia/package.nix
@@ -11,14 +11,14 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "eclipse-theia";
     repo = "theia";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-XMI+QsxXdrNSU+zJe+lOfYGkTimYiUJszYVE/sKfVHk=";
   };
 
   meta = {
     description = "Eclipse Theia is a cloud & desktop IDE framework implemented in TypeScript";
     homepage = "https://github.com/eclipse-theia/theia";
-    changelog = "https://github.com/eclipse-theia/theia/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/eclipse-theia/theia/blob/${src.tag}/CHANGELOG.md";
     license = with lib.licenses; [
       mit
       gpl2Only
