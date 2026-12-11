From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proftpd: add updateScript
Date: Fri, 11 Dec 2026 17:32:25 +0000
Message-ID: <600924.patch.045aab6c8439@nixpkgs.nixlore.dev>
In-Reply-To: <600924@nixpkgs.nixlore.dev>
References: <600924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600924/commits/045aab6c843958228c856635989ca5a5f93a8cff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit df46cb5988558db7f1b6ef298681459d7552b56b)
---
 pkgs/by-name/pr/proftpd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/proftpd/package.nix b/pkgs/by-name/pr/proftpd/package.nix
index 6e2eeba3fde6..eeb97b00867a 100644
--- a/pkgs/by-name/pr/proftpd/package.nix
+++ b/pkgs/by-name/pr/proftpd/package.nix
@@ -10,6 +10,7 @@
   ncurses,
   libxcrypt-legacy,
   removeReferencesTo,
+  nix-update-script,
 }:
 
 let
@@ -78,6 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
     remove-references-to -t $dev $out/bin/*
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "http://www.proftpd.org/";
     maintainers = [
