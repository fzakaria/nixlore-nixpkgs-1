From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oraclejdk_*: mark insecure and not updated
Date: Sat, 02 Nov 2024 01:32:15 +0000
Message-ID: <353038.patch.26b6d7729dad@nixpkgs.nixlore.dev>
In-Reply-To: <353038@nixpkgs.nixlore.dev>
References: <353038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353038/commits/26b6d7729dadaa0de3925484f45880aac25f6067
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://openjdk.org/groups/vulnerability/advisories/
(cherry picked from commit a50de591409d9e85449118ce4a704b61281e2b8a)
---
 pkgs/development/compilers/oraclejdk/jdk-linux-base.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
index d03419e96570..05045f9bccd2 100644
--- a/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
+++ b/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix
@@ -185,6 +185,9 @@ let result = stdenv.mkDerivation rec {
     license = licenses.unfree;
     platforms = [ "i686-linux" "x86_64-linux" "armv7l-linux" "aarch64-linux" ]; # some inherit jre.meta.platforms
     mainProgram = "java";
+    knownVulnerabilities = [
+      "The Oracle JDKs included with Nixpkgs have not been updated since 2021. They contain many known vulnerabilities (https://openjdk.org/groups/vulnerability/advisories/). OpenJDK provides a comparable alternative."
+    ];
   };
 
 }; in result
