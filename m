From: "me-it-is" <me-it-is@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: temurin-bin: cant load library from java.library.path
Date: Thu, 19 Jun 2025 17:20:02 +0000
Message-ID: <418203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418203
X-GitHub-Login: me-it-is
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Im trying to package a project that combines c++ and java. One of its functions has its own version of opencv that it builds. However when it tries to test it, it tries to load the .so file and throws this error 
```console
java.io.IOException: opencv_java4100d could not be loaded from path.
                attempted to load for platform /linux/x86-64/
```

### Steps to reproduce

follow the steps in this [readme](https://github.com/me-it-is/cant-link)

### Expected behaviour

When an app loads a library from a specific path it should be able to load it

### Screenshots

_No response_

### Relevant log output

```console
> Task :buildSrc:compileJava NO-SOURCE
> Task :buildSrc:compileGroovy UP-TO-DATE
> Task :buildSrc:processResources NO-SOURCE
> Task :buildSrc:classes UP-TO-DATE
> Task :buildSrc:jar UP-TO-DATE
Skipping builds for arm32 (toolchain is marked optional)
Skipping builds for arm64 (toolchain is marked optional)
Skipping builds for roboRio (toolchain is marked optional)
> Task :apriltag:generateResources-main UP-TO-DATE
> Task :apriltag:compileApriltagBaseLinuxx86-64ReleaseStaticLibraryApriltagBaseCpp UP-TO-DATE
> Task :apriltag:compileApriltagBaseLinuxx86-64ReleaseStaticLibraryApriltagBaseLinuxx86-64ReleaseStaticLibraryApriltagC UP-TO-DATE
> Task :apriltag:compileApriltagBaseLinuxx86-64ReleaseStaticLibraryApriltagBaseLinuxx86-64ReleaseStaticLibraryResourcesCpp UP-TO-DATE
> Task :apriltag:compileApriltagLinuxx86-64ReleaseSharedLibraryApriltagCpp UP-TO-DATE
> Task :wpimath:compileWpimathBaseLinuxx86-64ReleaseStaticLibraryWpimathBaseCpp UP-TO-DATE
> Task :wpimath:compileWpimathBaseLinuxx86-64ReleaseStaticLibraryWpimathBaseLinuxx86-64ReleaseStaticLibraryNanopbCpp UP-TO-DATE
> Task :wpimath:compileWpimathBaseLinuxx86-64ReleaseStaticLibraryWpimathBaseLinuxx86-64ReleaseStaticLibrarySleipnirCpp UP-TO-DATE
> Task :wpimath:compileWpimathLinuxx86-64ReleaseSharedLibraryWpimathCpp UP-TO-DATE
> Task :wpiutil:generateResources-main UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64ReleaseStaticLibraryWpiutilBaseCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64ReleaseStaticLibraryWpiutilBaseLinuxx86-64ReleaseStaticLibraryDebuggingCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64ReleaseStaticLibraryWpiutilBaseLinuxx86-64ReleaseStaticLibraryFmtlibCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64ReleaseStaticLibraryWpiutilBaseLinuxx86-64ReleaseStaticLibraryLlvmCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64ReleaseStaticLibraryWpiutilBaseLinuxx86-64ReleaseStaticLibraryMemoryCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64ReleaseStaticLibraryWpiutilBaseLinuxx86-64ReleaseStaticLibraryMpackCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64ReleaseStaticLibraryWpiutilBaseLinuxx86-64ReleaseStaticLibraryNanopbCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64ReleaseStaticLibraryWpiutilBaseLinuxx86-64ReleaseStaticLibraryProtobufCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64ReleaseStaticLibraryWpiutilBaseLinuxx86-64ReleaseStaticLibraryResourcesCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64ReleaseStaticLibraryWpiutilBaseLinuxx86-64ReleaseStaticLibraryWpiutilUnixCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilLinuxx86-64ReleaseSharedLibraryWpiutilCpp UP-TO-DATE
> Task :wpiutil:linkWpiutilLinuxx86-64ReleaseSharedLibrary UP-TO-DATE
> Task :wpiutil:wpiutilLinuxx86-64ReleaseSharedLibrary UP-TO-DATE
> Task :wpimath:linkWpimathLinuxx86-64ReleaseSharedLibrary UP-TO-DATE
> Task :wpimath:wpimathLinuxx86-64ReleaseSharedLibrary UP-TO-DATE
> Task :apriltag:linkApriltagLinuxx86-64ReleaseSharedLibrary UP-TO-DATE
> Task :apriltag:apriltagLinuxx86-64ReleaseSharedLibrary UP-TO-DATE
> Task :wpiunits:compileJava UP-TO-DATE
> Task :wpiutil:compileJava UP-TO-DATE
> Task :wpimath:compileJava UP-TO-DATE
> Task :apriltag:compileJava UP-TO-DATE
> Task :apriltag:compileApriltagJNISharedLinuxx86-64ReleaseSharedLibraryApriltagJNISharedCpp UP-TO-DATE
> Task :apriltag:linkApriltagJNISharedLinuxx86-64ReleaseSharedLibrary UP-TO-DATE
> Task :apriltag:_GROUP_edu_wpi_first_apriltag_ID_apriltag-cpp_CLS-linuxx86-64 UP-TO-DATE
> Task :apriltag:compileApriltagBaseLinuxx86-64DebugStaticLibraryApriltagBaseCpp UP-TO-DATE
> Task :apriltag:compileApriltagBaseLinuxx86-64DebugStaticLibraryApriltagBaseLinuxx86-64DebugStaticLibraryApriltagC UP-TO-DATE
> Task :apriltag:compileApriltagBaseLinuxx86-64DebugStaticLibraryApriltagBaseLinuxx86-64DebugStaticLibraryResourcesCpp UP-TO-DATE
> Task :apriltag:compileApriltagLinuxx86-64DebugSharedLibraryApriltagCpp UP-TO-DATE
> Task :wpimath:compileWpimathBaseLinuxx86-64DebugStaticLibraryWpimathBaseCpp UP-TO-DATE
> Task :wpimath:compileWpimathBaseLinuxx86-64DebugStaticLibraryWpimathBaseLinuxx86-64DebugStaticLibraryNanopbCpp UP-TO-DATE
> Task :wpimath:compileWpimathBaseLinuxx86-64DebugStaticLibraryWpimathBaseLinuxx86-64DebugStaticLibrarySleipnirCpp UP-TO-DATE
> Task :wpimath:compileWpimathLinuxx86-64DebugSharedLibraryWpimathCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64DebugStaticLibraryWpiutilBaseCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64DebugStaticLibraryWpiutilBaseLinuxx86-64DebugStaticLibraryDebuggingCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64DebugStaticLibraryWpiutilBaseLinuxx86-64DebugStaticLibraryFmtlibCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64DebugStaticLibraryWpiutilBaseLinuxx86-64DebugStaticLibraryLlvmCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64DebugStaticLibraryWpiutilBaseLinuxx86-64DebugStaticLibraryMemoryCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64DebugStaticLibraryWpiutilBaseLinuxx86-64DebugStaticLibraryMpackCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64DebugStaticLibraryWpiutilBaseLinuxx86-64DebugStaticLibraryNanopbCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64DebugStaticLibraryWpiutilBaseLinuxx86-64DebugStaticLibraryProtobufCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64DebugStaticLibraryWpiutilBaseLinuxx86-64DebugStaticLibraryResourcesCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilBaseLinuxx86-64DebugStaticLibraryWpiutilBaseLinuxx86-64DebugStaticLibraryWpiutilUnixCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilLinuxx86-64DebugSharedLibraryWpiutilCpp UP-TO-DATE
> Task :wpiutil:linkWpiutilLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :wpiutil:wpiutilLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :wpimath:linkWpimathLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :wpimath:wpimathLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :apriltag:linkApriltagLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :apriltag:apriltagLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :apriltag:compileApriltagJNISharedLinuxx86-64DebugSharedLibraryApriltagJNISharedCpp UP-TO-DATE
> Task :apriltag:linkApriltagJNISharedLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :apriltag:_GROUP_edu_wpi_first_apriltag_ID_apriltag-cpp_CLS-linuxx86-64debug UP-TO-DATE
> Task :apriltag:compileApriltagLinuxx86-64ReleaseStaticLibraryApriltagCpp UP-TO-DATE
> Task :apriltag:createApriltagBaseLinuxx86-64ReleaseStaticLibrary UP-TO-DATE
> Task :apriltag:copyBasePdbForapriltagLinuxx86-64ReleaseStaticLibrary NO-SOURCE
> Task :apriltag:createApriltagLinuxx86-64ReleaseStaticLibrary UP-TO-DATE
> Task :apriltag:_GROUP_edu_wpi_first_apriltag_ID_apriltag-cpp_CLS-linuxx86-64static UP-TO-DATE
> Task :apriltag:compileApriltagLinuxx86-64DebugStaticLibraryApriltagCpp UP-TO-DATE
> Task :apriltag:createApriltagBaseLinuxx86-64DebugStaticLibrary UP-TO-DATE
> Task :apriltag:copyBasePdbForapriltagLinuxx86-64DebugStaticLibrary NO-SOURCE
> Task :apriltag:createApriltagLinuxx86-64DebugStaticLibrary UP-TO-DATE
> Task :apriltag:_GROUP_edu_wpi_first_apriltag_ID_apriltag-cpp_CLS-linuxx86-64staticdebug UP-TO-DATE
> Task :apriltag:apriltagBaseLinuxx86-64DebugStaticLibrary UP-TO-DATE
> Task :apriltag:apriltagBaseLinuxx86-64ReleaseStaticLibrary UP-TO-DATE
> Task :apriltag:apriltagJNISharedLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :apriltag:compileApriltagDevLinuxx86-64ExecutableApriltagDevCpp UP-TO-DATE
> Task :wpiutil:compileWpiutilJNISharedLinuxx86-64DebugSharedLibraryWpiutilJNISharedCpp UP-TO-DATE
> Task :wpiutil:linkWpiutilJNISharedLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :wpiutil:wpiutilJNISharedLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :apriltag:linkApriltagDevLinuxx86-64Executable UP-TO-DATE
> Task :apriltag:apriltagDevLinuxx86-64Executable UP-TO-DATE
> Task :apriltag:apriltagJNISharedLinuxx86-64ReleaseSharedLibrary UP-TO-DATE
> Task :apriltag:apriltagLinuxx86-64DebugStaticLibrary UP-TO-DATE
> Task :apriltag:apriltagLinuxx86-64ReleaseStaticLibrary UP-TO-DATE
> Task :apriltag:linkApriltagTestLibLinuxx86-64DebugSharedLibrary NO-SOURCE
> Task :apriltag:apriltagTestLibLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :apriltag:createApriltagTestLibLinuxx86-64DebugStaticLibrary NO-SOURCE
> Task :apriltag:apriltagTestLibLinuxx86-64DebugStaticLibrary UP-TO-DATE
> Task :apriltag:linkApriltagTestLibLinuxx86-64ReleaseSharedLibrary NO-SOURCE
> Task :apriltag:apriltagTestLibLinuxx86-64ReleaseSharedLibrary UP-TO-DATE
> Task :apriltag:createApriltagTestLibLinuxx86-64ReleaseStaticLibrary NO-SOURCE
> Task :apriltag:apriltagTestLibLinuxx86-64ReleaseStaticLibrary UP-TO-DATE
> Task :apriltag:cppHeadersZip UP-TO-DATE
> Task :apriltag:cppSourcesZip UP-TO-DATE
> Task :apriltag:processResources UP-TO-DATE
> Task :apriltag:classes UP-TO-DATE
> Task :apriltag:jar UP-TO-DATE
> Task :apriltag:javadoc UP-TO-DATE
> Task :apriltag:javadocJar UP-TO-DATE
> Task :apriltag:outputJar UP-TO-DATE
> Task :apriltag:outputJavadocJar UP-TO-DATE
> Task :apriltag:outputSourcesJar UP-TO-DATE
> Task :apriltag:sourcesJar UP-TO-DATE
> Task :apriltag:assemble UP-TO-DATE
> Task :apriltag:checkApriltagBaseLinuxx86-64DebugStaticLibrary UP-TO-DATE
> Task :apriltag:checkApriltagBaseLinuxx86-64ReleaseStaticLibrary UP-TO-DATE
> Task :apriltag:checkApriltagDevLinuxx86-64Executable UP-TO-DATE
> Task :apriltag:checkApriltagJNISharedLinuxx86-64DebugSharedLibraryJniSymbols UP-TO-DATE
> Task :apriltag:checkApriltagJNISharedLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :apriltag:checkApriltagJNISharedLinuxx86-64ReleaseSharedLibraryJniSymbols UP-TO-DATE
> Task :apriltag:checkApriltagJNISharedLinuxx86-64ReleaseSharedLibrary UP-TO-DATE
> Task :apriltag:checkApriltagLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :apriltag:compileApriltagTestLinuxx86-64DebugGoogleTestExeApriltagCpp UP-TO-DATE
> Task :apriltag:compileApriltagTestLinuxx86-64DebugGoogleTestExeApriltagTestCpp UP-TO-DATE
> Task :thirdparty:googletest:compileGoogletestLinuxx86-64DebugStaticLibraryGoogletestCpp UP-TO-DATE
> Task :thirdparty:googletest:createGoogletestLinuxx86-64DebugStaticLibrary UP-TO-DATE
> Task :thirdparty:googletest:googletestLinuxx86-64DebugStaticLibrary UP-TO-DATE
> Task :apriltag:linkApriltagTestLinuxx86-64DebugGoogleTestExe UP-TO-DATE
> Task :apriltag:apriltagTestLinuxx86-64DebugGoogleTestExe UP-TO-DATE
> Task :apriltag:installApriltagTestLinuxx86-64DebugGoogleTestExe UP-TO-DATE
> Task :apriltag:runApriltagTestLinuxx86-64DebugGoogleTestExe UP-TO-DATE
> Task :apriltag:checkApriltagTestLinuxx86-64DebugGoogleTestExe UP-TO-DATE
> Task :apriltag:checkApriltagLinuxx86-64DebugStaticLibrary UP-TO-DATE
> Task :apriltag:checkApriltagLinuxx86-64ReleaseSharedLibrary UP-TO-DATE
> Task :apriltag:checkApriltagLinuxx86-64ReleaseStaticLibrary UP-TO-DATE
> Task :apriltag:checkApriltagTestLibLinuxx86-64DebugSharedLibrary UP-TO-DATE
> Task :apriltag:checkApriltagTestLibLinuxx86-64DebugStaticLibrary UP-TO-DATE
> Task :apriltag:checkApriltagTestLibLinuxx86-64ReleaseSharedLibrary UP-TO-DATE
> Task :apriltag:checkApriltagTestLibLinuxx86-64ReleaseStaticLibrary UP-TO-DATE
> Task :apriltag:compileDevJava UP-TO-DATE
> Task :apriltag:processDevResources NO-SOURCE
> Task :apriltag:devClasses UP-TO-DATE
> Task :apriltag:checkstyleDev UP-TO-DATE
> Task :apriltag:checkstyleMain UP-TO-DATE
> Task :apriltag:compileTestJava UP-TO-DATE
> Task :apriltag:processTestResources UP-TO-DATE
> Task :apriltag:testClasses UP-TO-DATE
> Task :apriltag:checkstyleTest UP-TO-DATE
> Task :wpimath:processResources UP-TO-DATE
> Task :wpimath:classes UP-TO-DATE
> Task :wpimath:jar UP-TO-DATE
> Task :wpiunits:processResources NO-SOURCE
> Task :wpiunits:classes UP-TO-DATE
> Task :wpiunits:jar UP-TO-DATE
> Task :wpiutil:processResources NO-SOURCE
> Task :wpiutil:classes UP-TO-DATE
> Task :wpiutil:jar UP-TO-DATE
> Task :apriltag:pmdDev UP-TO-DATE
> Task :apriltag:pmdMain UP-TO-DATE
> Task :apriltag:pmdTest UP-TO-DATE
> Task :apriltag:spotbugsDev UP-TO-DATE
> Task :apriltag:spotbugsMain UP-TO-DATE
> Task :apriltag:spotbugsTest UP-TO-DATE
> Task :spotlessInternalRegisterDependencies UP-TO-DATE
> Task :apriltag:spotlessGroovyGradle UP-TO-DATE
> Task :apriltag:spotlessGroovyGradleCheck UP-TO-DATE
> Task :apriltag:spotlessJava UP-TO-DATE
> Task :apriltag:spotlessJavaCheck UP-TO-DATE
> Task :apriltag:spotlessJson UP-TO-DATE
> Task :apriltag:spotlessJsonCheck UP-TO-DATE
> Task :apriltag:spotlessMisc UP-TO-DATE
> Task :apriltag:spotlessMiscCheck UP-TO-DATE
> Task :apriltag:spotlessXml UP-TO-DATE
> Task :apriltag:spotlessXmlCheck UP-TO-DATE
> Task :apriltag:spotlessCheck UP-TO-DATE
> Task :apriltag:installApriltagDevLinuxx86-64Executable UP-TO-DATE

> Task :apriltag:test FAILED

AprilTagDetectorTest > initializationError FAILED
    org.opentest4j.AssertionFailedError
        at app//edu.wpi.first.apriltag.AprilTagDetectorTest.beforeAll(AprilTagDetectorTest.java:41)

        Caused by:
        java.io.IOException: opencv_java4100d could not be loaded from path.
        	attempted to load for platform /linux/x86-64/
        Last Load Error: 
        no opencv_java4100d in java.library.path: /home/das-raff/Documents/code/robotics/allwpilib/apriltag/build/install/apriltagDev/linuxx86-64/lib
        JVM Location: /nix/store/pw2ycgcnpbmrnd7dmig7hpxqzvi2vx2a-temurin-bin-21.0.6/bin/.java-wrapped
            at edu.wpi.first.util.RuntimeLoader.loadLibrary(RuntimeLoader.java:47)
            at edu.wpi.first.apriltag.AprilTagDetectorTest.beforeAll(AprilTagDetectorTest.java:39)

> Task :apriltag:jacocoTestReport
119 actionable tasks: 2 executed, 117 up-to-date

Publishing build scan...
https://gradle.com/s/mw6llcrmrrliq
```

### Additional context

java resolves the name of the library to the correct path.
i also think that java is likely just blocking loading from any path but this seems excessive when its being built as part of the package.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250619.0069594`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/xxb2x4074cax3y95ch729hyspp5r7i7r-source`


### Notify maintainers

@taku0 @chayleaf @FliegendeWurst @Infinidoge @tomodachi94
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418203
