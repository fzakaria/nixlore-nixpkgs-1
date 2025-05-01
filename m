From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Thu, 01 May 2025 21:00:31 +0000
Message-ID: <395096.c2845767048@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2845767048
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to get builds working again like this (at least on nixpkgs 18dd725c29603f582cf1900e0d25f9f1063dbf11):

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

The issue appears to be that the Kotlin Gradle plugin is trying to write to the store, but just exits with exit code 1 and no error message when this fails.
