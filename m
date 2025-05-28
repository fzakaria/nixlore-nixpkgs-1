From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jiten: install completion files
Date: Wed, 28 May 2025 02:39:06 +0000
Message-ID: <411611.patch.6063c0eed512@nixpkgs.nixlore.dev>
In-Reply-To: <411611@nixpkgs.nixlore.dev>
References: <411611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411611/commits/6063c0eed512be58e3b0a7d7cd6a502f00112353
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jiten/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ji/jiten/package.nix b/pkgs/by-name/ji/jiten/package.nix
index 000c25ec2a1d..7b3cb786071a 100644
--- a/pkgs/by-name/ji/jiten/package.nix
+++ b/pkgs/by-name/ji/jiten/package.nix
@@ -5,6 +5,7 @@
   bash,
   makeWrapper,
   kanjidraw,
+  installShellFiles,
   pcre,
   sqlite,
   nodejs,
@@ -34,7 +35,10 @@ python3.pkgs.buildPythonApplication rec {
     ./cookie-fix.patch
   ];
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
   buildInputs = [
     pcre
     sqlite
@@ -66,6 +70,11 @@ python3.pkgs.buildPythonApplication rec {
   postInstall = ''
     # requires pywebview
     rm $out/bin/jiten-gui
+
+    installShellCompletion --cmd jiten \
+      --bash <(_JITEN_COMPLETE=bash_source $out/bin/jiten) \
+      --zsh <(_JITEN_COMPLETE=zsh_source $out/bin/jiten) \
+      --fish <(env _JITEN_COMPLETE=fish_source $out/bin/jiten)
   '';
 
   meta = with lib; {
