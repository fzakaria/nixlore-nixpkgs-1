From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-abbr: a newer installPhase approach
Date: Sat, 12 Oct 2024 22:25:13 +0000
Message-ID: <348162.patch.d90af1448cfa@nixpkgs.nixlore.dev>
In-Reply-To: <348162@nixpkgs.nixlore.dev>
References: <348162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348162/commits/d90af1448cfa1d7a013c80d435878023f92471bf
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/zsh/zsh-abbr/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/shells/zsh/zsh-abbr/default.nix b/pkgs/shells/zsh/zsh-abbr/default.nix
index 5294d7831a49..c9e0e9de85f8 100644
--- a/pkgs/shells/zsh/zsh-abbr/default.nix
+++ b/pkgs/shells/zsh/zsh-abbr/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  installShellFiles,
 }:
 stdenv.mkDerivation rec {
   pname = "zsh-abbr";
@@ -15,12 +16,18 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
+  nativeBuildInputs = [ installShellFiles ];
 
   installPhase = ''
-    install -D zsh-abbr.zsh $out/share/zsh/${pname}/abbr.plugin.zsh
-    # Needed so that `man` can find the manpage, since it looks via PATH
-    mkdir -p $out/bin
-    mv man $out/share/man
+    runHook preInstall
+
+    install zsh-abbr.plugin.zsh zsh-abbr.zsh -Dt $out/share/zsh/zsh-abbr/
+    install completions/_abbr -Dt $out/share/zsh/zsh-abbr/completions/
+
+    # Required for `man` to find the manpage of abbr, since it looks via PATH
+    installManPage man/man1/*
+
+    runHook postInstall
   '';
 
   meta = with lib; {
