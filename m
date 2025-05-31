From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter329: Unable to build apk
Date: Sat, 31 May 2025 14:41:38 +0000
Message-ID: <395096.c2925279928@nixpkgs.nixlore.dev>
In-Reply-To: <395096@nixpkgs.nixlore.dev>
References: <395096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395096#issuecomment-2925279928
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks all for the detailed reporting and investigation.

## Housekeeping

While I understand the temptation to share the sort of solutions involving copying things out of the store or using non-Nix Flutter distributions, I'll kindly request that we limit such discussion on this issue tracker, as it makes it harder to follow the technical discussion required to actually fix this issue properly.

I also think we've had enough downgrading discussion for now; the latest known good versions are **Gradle 8.8** and subsequently **AGP 8.6.1**.

## Debugging

Now, onto the issue at hand, here's where I'm at so far.

The most minimal reproduction I've got to so far is this, from the `android` directory:

```console
java -classpath gradle/wrapper/gradle-wrapper.jar org.gradle.wrapper.GradleWrapperMain --debug
```

Nothing suspicious is immediately obvious from the debug logs. It just mysteriously `exit 1`s when it looks like the build completes successfully.

[Tracing](https://docs.oracle.com/en/java/javase/21/docs/specs/man/java.html#enable-logging-with-the-jvm-unified-logging-framework) class loading, the last loaded class is the [`ProcessCompleter`](https://github.com/gradle/gradle/blob/v8.9.0/platforms/core-runtime/launcher/src/main/java/org/gradle/launcher/bootstrap/ProcessCompleter.java), which has a `completeWithFailure` method that exits with code 1. This matches the behaviour we are seeing.

Tracing exceptions, the last relevant exception appears to be a `ReportedException` thrown from [`RunBuildAction.run()`](https://github.com/gradle/gradle/blob/v8.9.0/platforms/core-runtime/launcher/src/main/java/org/gradle/launcher/cli/RunBuildAction.java#L54).

The only non-trivial exceptions I can see prior to that are a bunch of `java/lang/UnsatisfiedLinkError`s thrown by `loadLibrary` for terminal utility libraries (`tinfo`, `ncurses`) in `$HOME/.gradle/native/...`. These then trigger many `net/rubygrapefruit/platform/NativeIntegrationLinkageException`s, but [`NativeServices.backingConsoleDetector`](https://github.com/gradle/gradle/blob/master/platforms/core-runtime/native/src/main/java/org/gradle/internal/nativeintegration/services/NativeServices.java#L424) seems to be designed with this possibility in mind, so this is most likely just a red herring.
