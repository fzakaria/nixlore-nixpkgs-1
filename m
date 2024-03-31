From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] maven: Document with lib.fileset
Date: Sun, 31 Mar 2024 07:00:40 +0000
Message-ID: <300428.patch.0db400e2fea2@nixpkgs.nixlore.dev>
In-Reply-To: <300428@nixpkgs.nixlore.dev>
References: <300428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300428/commits/0db400e2fea20ce77864ea015e29b7f41f9cb0ff
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/maven.section.md | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/maven.section.md b/doc/languages-frameworks/maven.section.md
index e56beb102570..64b6b1395f22 100644
--- a/doc/languages-frameworks/maven.section.md
+++ b/doc/languages-frameworks/maven.section.md
@@ -203,7 +203,12 @@ Traditionally the Maven repository is at `~/.m2/repository`. We will override th
 stdenv.mkDerivation {
   name = "maven-repository";
   buildInputs = [ maven ];
-  src = ./.; # or fetchFromGitHub, cleanSourceWith, etc
+  # or fetchFromGitHub, cleanSourceWith, etc.
+  # lib.fileset prevents unnecessary rebuilds when default.nix changes.
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.difference ./. ./default.nix;
+  };
   buildPhase = ''
     mvn package -Dmaven.repo.local=$out
   '';
