From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: add toolchain paths to gradle.properties
Date: Mon, 31 Mar 2025 19:15:57 +0000
Message-ID: <366929.c2767169298@nixpkgs.nixlore.dev>
In-Reply-To: <366929@nixpkgs.nixlore.dev>
References: <366929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366929#issuecomment-2767169298
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Merging this will break the test introduced in #391822 I need to rewrite the test to now rely on the output of the `javaToolchains` task. Then it should be save to merge this change.

Okay, that looks like it fails due to the source changing. A patch like this should resolve it?
```
--- a/pkgs/development/tools/build-managers/gradle/default.nix
+++ b/pkgs/development/tools/build-managers/gradle/default.nix
@@ -302,9 +302,8 @@ rec {
                     env GRADLE_USER_HOME=$TMPDIR/gradle org.gradle.native.dir=$TMPDIR/native \
                       gradle javaToolchains --no-daemon --quiet --console plain > $out
                     cat $out | grep "Language Version:   11"
-                    cat $out | grep "Detected by:        environment variable 'JAVA_TOOLCHAIN_NIX_0'"
                     cat $out | grep "Language Version:   23"
-                    cat $out | grep "Detected by:        environment variable 'JAVA_TOOLCHAIN_NIX_1'"
+                    cat $out | grep "Detected by:        Gradle property 'org.gradle.java.installations.paths'"
                   '';
             } // gradle.tests;
           }
```

Or perhaps we want to be more specific and check something like `[[ 2 -eq $(cat out | grep -c "Detected by:        Gradle property 'org.gradle.java.installations.paths'") ]];`?
