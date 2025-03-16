From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbigkit: disable parallel tests
Date: Sun, 16 Mar 2025 22:47:49 +0000
Message-ID: <390518.patch.28b46461ca80@nixpkgs.nixlore.dev>
In-Reply-To: <390518@nixpkgs.nixlore.dev>
References: <390518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390518/commits/28b46461ca80955c2b77f6dc67d77707cd917144
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When parallel building is enabled by default tests always fail as
all intermediate files are removed on each test interferring with
every parallel test.
---
 pkgs/by-name/jb/jbigkit/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/jb/jbigkit/package.nix b/pkgs/by-name/jb/jbigkit/package.nix
index 92fc9d96d1ea..4e32005349f1 100644
--- a/pkgs/by-name/jb/jbigkit/package.nix
+++ b/pkgs/by-name/jb/jbigkit/package.nix
@@ -79,6 +79,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  # Testing deletes all files on each test, causes test failures.
+  enableParallelChecking = false;
+
   meta = {
     broken = stdenv.hostPlatform.isDarwin;
     description = "Software implementation of the JBIG1 data compression standard";
