From: "maximoffua" <maximoffua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Mon, 05 May 2025 13:18:24 +0000
Message-ID: <395096.c2850983875@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2850983875
X-GitHub-Login: maximoffua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've managed to get builds working again like this

At least this helps against the second problem:
```
Execution failed for task ':18b71d647a:compileKotlin'.
[        ] > java.nio.file.NoSuchFileException: /nix/store/8vnzihpqgg3ccl0zbvav0fmmzwij8pdc-flutter-wrapped-3.29.2-sdk-links/packages/flutter_tools/gradle/.gradle/kotlin/sessions/kotlin-compiler-18069360964799590179.salive
```

However, Gradle versions 8.9+ do not work with the provided patch. 

In summary, it is possible to build the project (which is compatible with Android SDK 34 or lower) using the patch

> ```nix
> pkgs.flutter.override (prev: rec {
>   flutter = prev.flutter.overrideAttrs (prevAttrs: {
>     patches = prevAttrs.patches ++ [
>       # This patch is needed to avoid the Kotlin Gradle plugin writing to the store.
>       (pkgs.writeText "kotlin-fix.patch" ''
>         --- a/packages/flutter_tools/gradle/build.gradle.kts
>         +++ b/packages/flutter_tools/gradle/build.gradle.kts
>         @@ -4,6 +4,8 @@
>          
>          import org.jetbrains.kotlin.gradle.dsl.JvmTarget
>          
>         +gradle.startParameter.projectCacheDir = layout.buildDirectory.dir("cache").get().asFile
>         +
>          plugins {
>              `java-gradle-plugin`
>              groovy
>       '')
>     ];
>     passthru = prevAttrs.passthru // {
>       sdk = flutter;
>     };
>   });
> })
> ```

but downgrading android SDK to 34 in flutter project:

in `android/app/build.gradle.kts`

```
android {
    namespace = "com.example.test"
    # compileSdk = flutter.sdkVersion
    compileSdk = 34
    ndkVersion = flutter.ndkVersion

```

downgrade AGP version in `android/settings.gradle.kts`
```kotlin
    id("com.android.application") version "8.2.1" apply false
```

and Gradle version in `android/gradle/wrapper/gradle-wrapper.properties`

```properties
distributionUrl=https\://services.gradle.org/distributions/gradle-8.8-all.zip
# distributionUrl=https\://services.gradle.org/distributions/gradle-8.10.2-all.zip
```
