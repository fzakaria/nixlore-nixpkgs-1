From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix indent
Date: Fri, 04 Apr 2025 08:49:02 +0000
Message-ID: <395965.patch.2e5d3a13b127@nixpkgs.nixlore.dev>
In-Reply-To: <395965@nixpkgs.nixlore.dev>
References: <395965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395965/commits/2e5d3a13b1273933d4a5ffa02ea78b1cfc04a628
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Olli Helenius <liff@iki.fi>
---
 pkgs/development/tools/build-managers/gradle/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
index e6fbdaec0767..1fc85c05e0eb 100644
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -306,7 +306,7 @@ rec {
                     cp -a $src/* .
                     substituteInPlace ./build.gradle --replace-fail '@JAVA_VERSION@' '${javaVersion}'
                     env GRADLE_USER_HOME=$TMPDIR/gradle org.gradle.native.dir=$TMPDIR/native \
-                     gradle run --no-daemon --quiet --console plain > $out
+                    gradle run --no-daemon --quiet --console plain > $out
                     grep -q "JAVA_VERSION: ${javaVersion}" $out || exit 1
                   '';
             } // gradle.tests;
