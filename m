From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/34] openbsd.{cap_mkdb,getty,login}: set meta.mainProgram
Date: Tue, 07 Jan 2025 06:32:24 +0000
Message-ID: <371699.patch.5b2e940a0011@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/5b2e940a00115bb6ad19b895535a482ca873a9cd
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix | 1 +
 pkgs/os-specific/bsd/openbsd/pkgs/getty.nix    | 2 ++
 pkgs/os-specific/bsd/openbsd/pkgs/login.nix    | 2 ++
 3 files changed, 5 insertions(+)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix b/pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix
index 34b818af1d7d..9fc457d1645a 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/cap_mkdb.nix
@@ -1,4 +1,5 @@
 { mkDerivation }:
 mkDerivation {
   path = "usr.bin/cap_mkdb";
+  meta.mainProgram = "cap_mkdb";
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix b/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix
index b93acd016721..d01aad009558 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/getty.nix
@@ -16,4 +16,6 @@ mkDerivation {
     mkdir -p $out/etc
     cp $BSDSRCDIR/etc/gettytab $out/etc/gettytab
   '';
+
+  meta.mainProgram = "getty";
 }
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/login.nix b/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
index a1d941d2a66a..79204735387b 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/login.nix
@@ -7,4 +7,6 @@ mkDerivation {
   buildInputs = [
     libutil
   ];
+
+  meta.mainProgram = "login";
 }
