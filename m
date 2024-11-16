From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nb: add passthru.tests.version
Date: Sat, 16 Nov 2024 03:30:35 +0000
Message-ID: <356342.patch.4de62b4c0fc4@nixpkgs.nixlore.dev>
In-Reply-To: <356342@nixpkgs.nixlore.dev>
References: <356342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356342/commits/4de62b4c0fc4a24e5efae581c440a5196773bd5a
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nb/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nb/nb/package.nix b/pkgs/by-name/nb/nb/package.nix
index 9d0b06910433..5ed7f0514f6f 100644
--- a/pkgs/by-name/nb/nb/package.nix
+++ b/pkgs/by-name/nb/nb/package.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, installShellFiles }:
+{ stdenv, lib, fetchFromGitHub, installShellFiles, testers, nb }:
 
 stdenv.mkDerivation rec {
   pname = "nb";
@@ -25,6 +25,14 @@ stdenv.mkDerivation rec {
     installShellCompletion --cmd nb etc/nb-completion.{bash,zsh,fish}
   '';
 
+  passthru = {
+    tests.version = testers.testVersion {
+      package = nb;
+      # Setting EDITOR to avoid: "Command line text editor not found"
+      command = "EDITOR=nano nb --version";
+    };
+  };
+
   meta = with lib; {
     description = "Command line note-taking, bookmarking, archiving, and knowledge base application";
     longDescription = ''
