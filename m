From: "Thibault Gagnaux" <thibault.gagnaux@bit.admin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] manifest-tool: remove import from derivation
Date: Sun, 07 Jan 2024 21:08:48 +0000
Message-ID: <279451.patch.e29446a630bd@nixpkgs.nixlore.dev>
In-Reply-To: <279451@nixpkgs.nixlore.dev>
References: <279451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279451/commits/e29446a630bdcf24d28515f2262af6700882b890
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/manifest-tool/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/manifest-tool/default.nix b/pkgs/development/tools/manifest-tool/default.nix
index 1ec4f92947c9..bba035d01e7c 100644
--- a/pkgs/development/tools/manifest-tool/default.nix
+++ b/pkgs/development/tools/manifest-tool/default.nix
@@ -32,13 +32,16 @@ buildGoModule rec {
     "-s"
     "-w"
     "-X main.version=${version}"
-    "-X main.gitCommit=${builtins.readFile "${src}/.git-revision"}"
   ] ++ lib.optionals stdenv.hostPlatform.isStatic [
     "-linkmode=external"
     "-extldflags"
     "-static"
   ];
 
+  preConfigure = ''
+    export ldflags+=" -X main.gitCommit=$(cat .git-revision)"
+  '';
+
   tags = lib.optionals stdenv.hostPlatform.isStatic [
     "cgo"
     "netgo"
