From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] optinix: fix build
Date: Sat, 03 May 2025 12:09:19 +0000
Message-ID: <403904.patch.d4a9346f0e35@nixpkgs.nixlore.dev>
In-Reply-To: <403904@nixpkgs.nixlore.dev>
References: <403904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403904/commits/d4a9346f0e35e25313d33bacef500082b15142cc
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/optinix/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/op/optinix/package.nix b/pkgs/by-name/op/optinix/package.nix
index 044b190e4e20..21a69da48689 100644
--- a/pkgs/by-name/op/optinix/package.nix
+++ b/pkgs/by-name/op/optinix/package.nix
@@ -20,11 +20,6 @@ buildGoModule rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  preBuild = ''
-    substituteInPlace vendor/modernc.org/libc/honnef.co/go/netdb/netdb.go \
-      --replace-fail '!os.IsNotExist(err)' '!os.IsNotExist(err) && !os.IsPermission(err)'
-  '';
-
   postInstall = ''
     installShellCompletion --cmd optinix \
       --bash <($out/bin/optinix completion bash) \
