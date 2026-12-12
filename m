From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] git-reparent: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:16:40 +0000
Message-ID: <601255.patch.8f43d7af3ce2@nixpkgs.nixlore.dev>
In-Reply-To: <601255@nixpkgs.nixlore.dev>
References: <601255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601255/commits/8f43d7af3ce21027b292db18fa881cded20a7ba1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-reparent/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/gi/git-reparent/package.nix b/pkgs/by-name/gi/git-reparent/package.nix
index ad116492c9c8..e77a6e7ccadf 100644
--- a/pkgs/by-name/gi/git-reparent/package.nix
+++ b/pkgs/by-name/gi/git-reparent/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
+  bashNonInteractive,
   git,
   gnused,
 }:
@@ -18,8 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0v0yxydpw6r4awy0hb7sbnh520zsk86ibzh1xjf3983yhsvkfk5v";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
+  # Shebang of git-reparent
+  buildInputs = [ bashNonInteractive ];
+
   dontBuild = true;
 
   installPhase = ''
