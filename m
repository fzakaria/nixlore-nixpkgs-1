From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] kubernetes-helmPlugins.helm-secrets: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:40:58 +0000
Message-ID: <601271.patch.ea3542a2b0a8@nixpkgs.nixlore.dev>
In-Reply-To: <601271@nixpkgs.nixlore.dev>
References: <601271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601271/commits/ea3542a2b0a80ad2e409429e491cc26f1bfeafb1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/helm/plugins/helm-secrets.nix         | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
index 7b23822646e0..e5b0e1eb6111 100644
--- a/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
+++ b/pkgs/applications/networking/cluster/helm/plugins/helm-secrets.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  bashNonInteractive,
   fetchFromGitHub,
   makeWrapper,
   coreutils,
@@ -22,8 +23,12 @@ stdenv.mkDerivation rec {
     hash = "sha256-gCsXnZCvQqc5PIQGheOdzZ1YSUNDhbMvJIROMGA65Jg=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [
+    bashNonInteractive # Shebangs of the installed scripts
     getopt
     sops
   ];
