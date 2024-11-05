From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] netbsd.install: drop `darwin.libutil` dependency
Date: Tue, 05 Nov 2024 17:16:51 +0000
Message-ID: <353873.patch.7863b8cf18a5@nixpkgs.nixlore.dev>
In-Reply-To: <353873@nixpkgs.nixlore.dev>
References: <353873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353873/commits/7863b8cf18a5a895c85d3b22cc2e8b6007596380
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/pkgs/install/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/install/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/install/package.nix
index b179544eaee3..84934b592171 100644
--- a/pkgs/os-specific/bsd/netbsd/pkgs/install/package.nix
+++ b/pkgs/os-specific/bsd/netbsd/pkgs/install/package.nix
@@ -11,7 +11,6 @@
   groff,
   compatIfNeeded,
   fts,
-  darwin,
   stdenv,
 }:
 
@@ -44,8 +43,7 @@ mkDerivation {
     # fts header is needed. glibc already has this header, but musl doesn't,
     # so make sure pkgsMusl.netbsd.install still builds in case you want to
     # remove it!
-    ++ [ fts ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.libutil ];
+    ++ [ fts ];
   installPhase = ''
     runHook preInstall
 
