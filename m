From: "lumpsoid" <lumpsoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Wed, 04 Sep 2024 07:39:23 +0000
Message-ID: <289936.c2328139228@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2328139228
X-GitHub-Login: lumpsoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FlafyDev
only on flutter 3.24 `github:NixOS/nixpkgs/b833ff01a0d694b910daca6e2ff4a3f26dee478c` I got the error about the flutter plugin
```
Running Gradle task 'assembleRelease'...                        

FAILURE: Build failed with an exception.

* Where:
Settings file '/home/<project path>/android/settings.gradle' line: 25

* What went wrong:
Error resolving plugin [id: 'dev.flutter.flutter-plugin-loader', version: '1.0.0']
> A problem occurred configuring project ':gradle'.
   > Could not create service of type OutputFilesRepository using ExecutionGradleServices.createOutputFilesRepository().
      > Failed to create directory '/nix/store/wp7165dbyc8w8ng10qaxkfsrrr9rc5hs-flutter-wrapped-3.24.1-sdk-links/packages/flutter_tools/gradle/.gradle/buildOutputCleanup'

* Try:
> Run with --stacktrace option to get the stack trace.
> Run with --info or --debug option to get more log output.
> Run with --scan to get full insights.

* Get more help at https://help.gradle.org

BUILD FAILED in 3s
Running Gradle task 'assembleRelease'...                            4.0s
Gradle task assembleRelease failed with exit code 1
```
Settings file '/home/<project path>/android/settings.gradle' line: 25 contains
```
plugins {
    id "dev.flutter.flutter-plugin-loader" version "1.0.0" << 25th line
    id "com.android.application" version "7.3.0" apply false
}

```
on flutter 3.22 `github:NixOS/nixpkgs/4877ea239f4d02410c3516101faf35a81af0c30e` I have successfully built the project
