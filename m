From: "maximoffua" <maximoffua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Wed, 30 Apr 2025 03:39:38 +0000
Message-ID: <395096.c2840719852@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2840719852
X-GitHub-Login: maximoffua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have observed this problem even with `pkgs.flutter327` (actually pkgs.flutter, but before update). Flutter 3.27 works well, until I updated gradle to 8.9. With any gradle version above 8.8 the APK build is broken. It just exits with status 1 without any message.

---

The second problem appears, with Flutter version 3.29, but Gradle 8.8. So, here gradle works, but [nixpkgs patch](pkgs/development/compilers/flutter/versions/3_29/patches/gradle-flutter-tools-wrapper.patch) for flutter seems to be ignored.

> ```
> Execution failed for task ':18b71d647a:compileKotlin'.
> [        ] > java.nio.file.NoSuchFileException: /nix/store/8vnzihpqgg3ccl0zbvav0fmmzwij8pdc-flutter-wrapped-3.29.2-sdk-links/packages/flutter_tools/gradle/.gradle/kotlin/sessions/kotlin-compiler-18069360964799590179.salive
> ```

I have noticed, that Flutter 3.29 switched to Kotlin in `android/build.gradle.kts` and the patch exploits the trick, that gradle prefers `settings.gradle` over `settings.gradle.kts`. I thought, that this might stop working after the flutter completely switched to `*.gradle.kts`.

Unfortunately, I cannot fix this because I did not get yet how to debug nix derivations. Also, Java build system with its implications makes me helpless.

I am using a Flutter container with Android SDK so far.
