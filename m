From: "Akshat Agarwal" <hey@akshat.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopls: use go 1.21 for build
Date: Sat, 21 Oct 2023 11:41:54 +0000
Message-ID: <262523.patch.e40c977696ba@nixpkgs.nixlore.dev>
In-Reply-To: <262523@nixpkgs.nixlore.dev>
References: <262523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262523/commits/e40c977696ba601d62a0d1f27f7284c14e9a0df6
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 384c1415b6b0..5a926208f2c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18406,7 +18406,9 @@ with pkgs;
 
   glslls = callPackage ../development/tools/language-servers/glslls { };
 
-  gopls = callPackage ../development/tools/language-servers/gopls { };
+  gopls = callPackage ../development/tools/language-servers/gopls {
+    buildGoModule = buildGo121Module;
+  };
 
   helm-ls = callPackage ../development/tools/language-servers/helm-ls { };
 
