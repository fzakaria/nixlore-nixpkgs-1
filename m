From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Sat, 17 May 2025 14:45:53 +0000
Message-ID: <395096.c2888435985@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2888435985
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
pkgs.flutter.override (prev: rec {
  flutter = prev.flutter.overrideAttrs (prevAttrs: {
    patches = prevAttrs.patches ++ [
      # This patch is needed to avoid the Kotlin Gradle plugin writing to the store.
      (pkgs.writeText "kotlin-fix.patch" ''
        --- a/packages/flutter_tools/gradle/build.gradle.kts
        +++ b/packages/flutter_tools/gradle/build.gradle.kts
        @@ -4,6 +4,8 @@
         
         import org.jetbrains.kotlin.gradle.dsl.JvmTarget
         
        +gradle.startParameter.projectCacheDir = layout.buildDirectory.dir("cache").get().asFile
        +
         plugins {
             `java-gradle-plugin`
             groovy
      '')
    ];
    passthru = prevAttrs.passthru // {
      sdk = flutter;
    };
  });
})
```
this is not needed anymore since this is merged #406579
