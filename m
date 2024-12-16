From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pgroll: 0.7.0 -> 0.8.0
Date: Mon, 16 Dec 2024 19:16:27 +0000
Message-ID: <365668.patch.a7292e0037b9@nixpkgs.nixlore.dev>
In-Reply-To: <365668@nixpkgs.nixlore.dev>
References: <365668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365668/commits/a7292e0037b9eed46abba2078fff3156b9f5bcbb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgroll/package.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pg/pgroll/package.nix b/pkgs/by-name/pg/pgroll/package.nix
index a6652e3d0992..3aadec005797 100644
--- a/pkgs/by-name/pg/pgroll/package.nix
+++ b/pkgs/by-name/pg/pgroll/package.nix
@@ -2,19 +2,30 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  libpg_query,
+  xxHash,
 }:
 buildGoModule rec {
   pname = "pgroll";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "xataio";
     repo = "pgroll";
-    rev = "v${version}";
-    hash = "sha256-7hIdm/qdcwlXC+vrEbjmBunORfEyItsr+Hia5u4ZBZk=";
+    tag = "v${version}";
+    hash = "sha256-iRa1dCUKmGUBpWjQXgKGrVu69WaTGQD8XhKmNxkF0JI=";
   };
 
-  vendorHash = "sha256-jP4tTV/4kgT86d46L47Jcr/7ZtP2rL8boZiwqLvYo40=";
+  vendorHash = "sha256-XTypaCEB0+cfAmN4UyDRQgiF7spQhkiH2jCwjhd3I8Y=";
+
+  excludedPackages = [
+    "dev"
+  ];
+
+  buildInputs = [
+    libpg_query
+    xxHash
+  ];
 
   # Tests require a running docker daemon
   doCheck = false;
