From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-abbr: 5.8.3 -> 6.0.1
Date: Thu, 12 Dec 2024 15:57:06 +0000
Message-ID: <364640.patch.a3a24faa2ff1@nixpkgs.nixlore.dev>
In-Reply-To: <364640@nixpkgs.nixlore.dev>
References: <364640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364640/commits/a3a24faa2ff128f4c4111044c0e5ef8cc12f5bc1
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-abbr/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-abbr/package.nix b/pkgs/by-name/zs/zsh-abbr/package.nix
index c9e0e9de85f8..2f096fb4735f 100644
--- a/pkgs/by-name/zs/zsh-abbr/package.nix
+++ b/pkgs/by-name/zs/zsh-abbr/package.nix
@@ -6,13 +6,14 @@
 }:
 stdenv.mkDerivation rec {
   pname = "zsh-abbr";
-  version = "5.8.3";
+  version = "6.0.1";
 
   src = fetchFromGitHub {
     owner = "olets";
     repo = "zsh-abbr";
     rev = "v${version}";
-    hash = "sha256-Kl98S1S4Ds9TF3H1YOjwds38da++/5rpgO/oAfKwRrc=";
+    hash = "sha256-PWr8o0so2ZfQJkinkLRa4bFxZtw0Lgs7UXVWvd/rWF0";
+    fetchSubmodules = true;
   };
 
   strictDeps = true;
@@ -21,8 +22,11 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install zsh-abbr.plugin.zsh zsh-abbr.zsh -Dt $out/share/zsh/zsh-abbr/
-    install completions/_abbr -Dt $out/share/zsh/zsh-abbr/completions/
+    install *.zsh -Dt $out/share/zsh/zsh-abbr/
+    install completions/* -Dt $out/share/zsh/zsh-abbr/completions/
+
+    install zsh-job-queue/*.zsh -Dt $out/share/zsh/zsh-abbr/zsh-job-queue/
+    install zsh-job-queue/completions/* -Dt $out/share/zsh/zsh-abbr/zsh-job-queue/completions/
 
     # Required for `man` to find the manpage of abbr, since it looks via PATH
     installManPage man/man1/*
