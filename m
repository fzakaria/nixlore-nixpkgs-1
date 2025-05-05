From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-stree: drop
Date: Mon, 05 May 2025 06:43:13 +0000
Message-ID: <404292.patch.96ba3cb4b90f@nixpkgs.nixlore.dev>
In-Reply-To: <404292@nixpkgs.nixlore.dev>
References: <404292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404292/commits/96ba3cb4b90fd4e8ec00aefac7b2050170bb5fa1
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream hasn't seen any activity for 10 years and has a deprecation notice with an alternative recommendation
---
 pkgs/by-name/gi/git-stree/package.nix | 33 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/by-name/gi/git-stree/package.nix

diff --git a/pkgs/by-name/gi/git-stree/package.nix b/pkgs/by-name/gi/git-stree/package.nix
deleted file mode 100644
index 3c8d83d6e1c1..000000000000
--- a/pkgs/by-name/gi/git-stree/package.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  ...
-}:
-
-stdenv.mkDerivation {
-  pname = "git-stree";
-  version = "0.4.5";
-
-  src = fetchFromGitHub {
-    owner = "tdd";
-    repo = "git-stree";
-    rev = "0.4.5";
-    sha256 = "0y5h44n38w6rhy9m591dvibxpfggj3q950ll7y4h49bhpks4m0l9";
-  };
-
-  installPhase = ''
-    mkdir -p $out/bin $out/share/bash-completion/completions
-    install -m 0755 git-stree $out/bin/
-    install -m 0644 git-stree-completion.bash $out/share/bash-completion/completions/
-  '';
-
-  meta = with lib; {
-    description = "Better Git subtree helper command";
-    homepage = "http://deliciousinsights.github.io/git-stree";
-    license = licenses.mit;
-    maintainers = [ maintainers.benley ];
-    platforms = platforms.unix;
-    mainProgram = "git-stree";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index a134f3e95f00..82f67e9bd035 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -727,6 +727,7 @@ mapAliases {
   ''; # Added 2024-10-12
   git-backup = throw "git-backup has been removed, as it has been abandoned upstream. Consider using git-backup-go instead.";
   git-credential-1password = throw "'git-credential-1password' has been removed, as the upstream project is deleted."; # Added 2024-05-20
+  git-stree = throw "'git-stree' has been deprecated by upstream. Upstream recommends using 'git-subrepo' as a replacement."; # Added 2025-05-05
 
   gitAndTools = self // {
     darcsToGit = darcs-to-git;
