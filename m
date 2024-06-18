From: "Dave Syer" <david_syer@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbang: make jbang able to see itself
Date: Tue, 18 Jun 2024 05:53:26 +0000
Message-ID: <320698.patch.68942a074faf@nixpkgs.nixlore.dev>
In-Reply-To: <320698@nixpkgs.nixlore.dev>
References: <320698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320698/commits/68942a074faff644fb5bfe62e3525a6dd76fdcff
X-GitHub-Login: dsyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand why it has been restricted to a limited PATH, but it seems
reasonable that jbang can execute itself. There are tools out there that
assume as much (e.g. the Jupyter kernel jbang-catalog).
---
 pkgs/development/tools/jbang/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/jbang/default.nix b/pkgs/development/tools/jbang/default.nix
index a21d26def2c3..e76caa4c58d8 100644
--- a/pkgs/development/tools/jbang/default.nix
+++ b/pkgs/development/tools/jbang/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     cp -r . $out
     wrapProgram $out/bin/jbang \
       --set JAVA_HOME ${jdk} \
-      --set PATH ${lib.makeBinPath [ coreutils jdk curl ]}
+      --set PATH ${lib.makeBinPath [ (placeholder "out") coreutils jdk curl ]}
     runHook postInstall
   '';
 
