From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv: documentation on aapt via `GRADLE_OPTS` is wrong/does not work
Date: Sun, 27 Apr 2025 13:55:16 +0000
Message-ID: <402297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402297
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the current documentation:

https://github.com/NixOS/nixpkgs/blob/83e07f64542f95867800dd47aa28b1e943342d5b/doc/languages-frameworks/android.section.md?plain=1#L262-L280

However, when I try to run gradle with `GRADLE_OPTS=-Dorg.gradle.project.android.aapt2FromMavenOverride=/nix/store/k8spr2mqms0xdbk1gc9ychx2avh66c7g-androidsdk/libexec/android-sdk/build-tools/35.0.0/aapt2`, gradle still attempts to use the FHS-assuming binary it downloaded to the gradle cache which predictably fails:

```
> Could not resolve all files for configuration ':app:premiumDebugRuntimeClasspath'.
   > Failed to transform biometric-1.2.0-alpha05.aar (androidx.biometric:biometric:1.2.0-alpha05) to match attributes {artifactType=android-compiled-dependencies-resources, org.gradle.category=library, org.gradle.dependency.bundling=external, org.gradle.libraryelements=aar, org.gradle.status=release, org.gradle.usage=java-runtime}.
      > Execution failed for AarResourcesCompilerTransform: /Users/atemu/.gradle/caches/8.13/transforms/a203d07b82655c0b98705869af96ec4f/transformed/biometric-1.2.0-alpha05.
         > AAPT2 aapt2-8.9.1-12782657-linux Daemon #0: Daemon startup failed
           This should not happen under normal circumstances, please file an issue if it does.
```

`--scan` to get any sort of useful information out of gradle (why doesn't it just print the stderr of the failing command by default?!) confirms what it's doing:

```
            AAPT2 aapt2-8.9.1-12782657-linux Daemon #1: Unexpected error output: Could not start dynamically linked executable: /Users/atemu/.gradle/caches/8.13/transforms/d828a5b8de1e37f81feb90173f16523e/transformed/aapt2-8.9.1-12782657-linux/aapt2
            AAPT2 aapt2-8.9.1-12782657-linux Daemon #1: Unexpected error output: NixOS cannot run dynamically linked executables intended for generic
            AAPT2 aapt2-8.9.1-12782657-linux Daemon #1: Unexpected error output: linux environments out of the box. For more information, see:
            AAPT2 aapt2-8.9.1-12782657-linux Daemon #1: Unexpected error output: https://nix.dev/permalink/stub-ld
```

According to [this](https://discuss.gradle.org/t/gradle-opts-is-not-really-about-gradle-command-line-arguments-but-about-vm-options/25848), this env var apparently isn't about gradle cmd line opts at all and only concerns JVM options. This does not strike me as sane design in any way shape or form. There does not appear to be an environment variable documented which does what we want it to do.

I think we should instead solve this using a gradle wrapper (as in our own wrapping, not gradlew). Perhaps that would be a better design anyways given how easy it is to accidentally override env vars. 

cc @numinit  who authored this in 5b91d4ab65748285ffad3e309bba2e7475c7d3db

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402297
