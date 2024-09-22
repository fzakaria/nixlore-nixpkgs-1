From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-serve: mark as broken on darwin
Date: Sun, 22 Sep 2024 14:08:25 +0000
Message-ID: <343728.patch.f7e7cd2ff684@nixpkgs.nixlore.dev>
In-Reply-To: <343728@nixpkgs.nixlore.dev>
References: <343728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343728/commits/f7e7cd2ff6841eb50604a3bd7554ec18d68e8b98
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also remove unused patch
---
 .../package-management/nix-serve/default.nix  |  2 +
 .../nix-serve/nix-command.patch               | 40 -------------------
 2 files changed, 2 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/tools/package-management/nix-serve/nix-command.patch

diff --git a/pkgs/tools/package-management/nix-serve/default.nix b/pkgs/tools/package-management/nix-serve/default.nix
index f8e181e9fa21..2ece72b66bf1 100644
--- a/pkgs/tools/package-management/nix-serve/default.nix
+++ b/pkgs/tools/package-management/nix-serve/default.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation {
     description = "Utility for sharing a Nix store as a binary cache";
     maintainers = [ maintainers.eelco ];
     license = licenses.lgpl21;
+    # See https://github.com/edolstra/nix-serve/issues/57
+    broken = stdenv.isDarwin;
     platforms = nix.meta.platforms;
     mainProgram = "nix-serve";
   };
diff --git a/pkgs/tools/package-management/nix-serve/nix-command.patch b/pkgs/tools/package-management/nix-serve/nix-command.patch
deleted file mode 100644
index 5bf8eaac8711..000000000000
--- a/pkgs/tools/package-management/nix-serve/nix-command.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-From 9e434fff4486afeb3cc3f631f6dc56492b204704 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
-Date: Wed, 31 Jul 2024 23:53:31 +0200
-Subject: [PATCH] add extra-experimental-features for nix-command
-
-fixes https://github.com/NixOS/nixpkgs/pull/331230
----
- nix-serve.psgi | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/nix-serve.psgi b/nix-serve.psgi
-index 928fa3b..65a8680 100644
---- a/nix-serve.psgi
-+++ b/nix-serve.psgi
-@@ -64,7 +64,7 @@ my $app = sub {
-         return [404, ['Content-Type' => 'text/plain'], ["Incorrect NAR hash. Maybe the path has been recreated.\n"]]
-             unless $narHash eq "sha256:$expectedNarHash";
-         my $fh = new IO::Handle;
--        open $fh, "-|", "nix", "dump-path", "--", $storePath;
-+        open $fh, "-|", "nix", "--extra-experimental-features", "nix-command", "dump-path", "--", $storePath;
-         return [200, ['Content-Type' => 'text/plain', 'Content-Length' => $narSize], $fh];
-     }
- 
-@@ -75,14 +75,14 @@ my $app = sub {
-         return [404, ['Content-Type' => 'text/plain'], ["No such path.\n"]] unless $storePath;
-         my ($deriver, $narHash, $time, $narSize, $refs) = $store->queryPathInfo($storePath, 1) or die;
-         my $fh = new IO::Handle;
--        open $fh, "-|", "nix", "dump-path", "--", $storePath;
-+        open $fh, "-|", "nix", "--extra-experimental-features", "nix-command", "dump-path", "--", $storePath;
-         return [200, ['Content-Type' => 'text/plain', 'Content-Length' => $narSize], $fh];
-     }
- 
-     elsif ($path =~ /^\/log\/([0-9a-z]+-[0-9a-zA-Z\+\-\.\_\?\=]+)/) {
-         my $storePath = "$Nix::Config::storeDir/$1";
-         my $fh = new IO::Handle;
--        open $fh, "-|", "nix", "log", $storePath;
-+        open $fh, "-|", "nix", "--extra-experimental-features", "nix-command", "log", $storePath;
-         return [200, ['Content-Type' => 'text/plain' ], $fh];
-     }
- 
