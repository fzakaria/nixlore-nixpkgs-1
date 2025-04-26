From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] rPackages.rJava: make build deterministic
Date: Sat, 26 Apr 2025 20:18:12 +0000
Message-ID: <402118.patch.e3a839a6787d@nixpkgs.nixlore.dev>
In-Reply-To: <402118@nixpkgs.nixlore.dev>
References: <402118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402118/commits/e3a839a6787d9084b4086eb781ba1dffa005bc74
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ec73ca5602a5..b0cf3baf1350 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -693,6 +693,7 @@ let
     ];
     rjags = [ pkgs.jags ];
     rJava = with pkgs; [
+      stripJavaArchivesHook
       zlib
       bzip2.dev
       icu
