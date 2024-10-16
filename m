From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.9.8 -> 3.9.9
Date: Wed, 16 Oct 2024 00:03:12 +0000
Message-ID: <348864.c2415368035@nixpkgs.nixlore.dev>
In-Reply-To: <348864@nixpkgs.nixlore.dev>
References: <348864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348864#issuecomment-2415368035
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Duplicate of #348802, but the diff is the same so whatever 😁

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 348864`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- protege

  :x: 2 packages failed to build:

- certificate-ripper
- digital

  :white_check_mark: 9 packages built:

- bytecode-viewer
- gol
- h2
- h2.doc
- jugglinglab
- kotlin-language-server
- mariadb-connector-java
- quark-goldleaf
- tabula-java

Some test failures on my end:
```
[INFO] Results:
[INFO]
[ERROR] Errors:
[ERROR]   DependencyAnalyserTest.testBacktrackCompleteness:119 » Node 未能启动服务器！
[ERROR]   TestExamples.testDistExamples:43 »  errors testing files: 1
[ERROR]   TestExamplesLanguage.testDistExamples:23 »  errors testing files: 1
[INFO]
[ERROR] Tests run: 820, Failures: 0, Errors: 3, Skipped: 0
```
```
[INFO] Running de.neemann.digital.analyse.DependencyAnalyserTest
[ERROR] Tests run: 4, Failures: 0, Errors: 1, Skipped: 0, Time elapsed: 0.019 s <<< FAILURE! - in de.neemann.digital.analyse.DependencyAnalyserTest
[ERROR] testBacktrackCompleteness(de.neemann.digital.analyse.DependencyAnalyserTest)  Time elapsed: 0.006 s  <<< ERROR!
de.neemann.digital.core.NodeException: 未能启动服务器！
        at de.neemann.digital.analyse.DependencyAnalyserTest.testBacktrackCompleteness(DependencyAnalyserTest.java:119)
Caused by: java.net.SocketException: Operation not permitted
        at de.neemann.digital.analyse.DependencyAnalyserTest.testBacktrackCompleteness(DependencyAnalyserTest.java:119)
```
```
-- tested 330 examples
errors: 1
----> error in: /private/tmp/nix-build-digital-0.31.drv-0/source/src/main/dig/misc/Telnet.dig
de.neemann.digital.core.NodeException: 未能启动服务器！
        at de.neemann.digital.core.io.telnet.Telnet.init(Telnet.java:103)
        at de.neemann.digital.draw.model.ModelCreator.createModel(ModelCreator.java:307)
        at de.neemann.digital.integration.ToBreakRunner.<init>(ToBreakRunner.java:68)
        at de.neemann.digital.integration.ToBreakRunner.<init>(ToBreakRunner.java:57)
        at de.neemann.digital.lang.TestExamplesLanguage.check(TestExamplesLanguage.java:32)
        at de.neemann.digital.integration.FileScanner.scanIntern(FileScanner.java:81)
        at de.neemann.digital.integration.FileScanner.scanIntern(FileScanner.java:67)
        at de.neemann.digital.integration.FileScanner.scan(FileScanner.java:39)
        at de.neemann.digital.lang.TestExamplesLanguage.testDistExamples(TestExamplesLanguage.java:23)
        at java.base/jdk.internal.reflect.DirectMethodHandleAccessor.invoke(DirectMethodHandleAccessor.java:103)
        at java.base/java.lang.reflect.Method.invoke(Method.java:580)
        at junit.framework.TestCase.runTest(TestCase.java:177)
        at junit.framework.TestCase.runBare(TestCase.java:142)
        at junit.framework.TestResult$1.protect(TestResult.java:122)
        at junit.framework.TestResult.runProtected(TestResult.java:142)
        at junit.framework.TestResult.run(TestResult.java:125)
        at junit.framework.TestCase.run(TestCase.java:130)
        at junit.framework.TestSuite.runTest(TestSuite.java:241)
        at junit.framework.TestSuite.run(TestSuite.java:236)
        at org.junit.internal.runners.JUnit38ClassRunner.run(JUnit38ClassRunner.java:90)
        at org.apache.maven.surefire.junit4.JUnit4Provider.execute(JUnit4Provider.java:365)
        at org.apache.maven.surefire.junit4.JUnit4Provider.executeWithRerun(JUnit4Provider.java:273)
        at org.apache.maven.surefire.junit4.JUnit4Provider.executeTestSet(JUnit4Provider.java:238)
        at org.apache.maven.surefire.junit4.JUnit4Provider.invoke(JUnit4Provider.java:159)
        at org.apache.maven.surefire.booter.ForkedBooter.invokeProviderInSameClassLoader(ForkedBooter.java:384)
        at org.apache.maven.surefire.booter.ForkedBooter.runSuitesInProcess(ForkedBooter.java:345)
        at org.apache.maven.surefire.booter.ForkedBooter.execute(ForkedBooter.java:126)
        at org.apache.maven.surefire.booter.ForkedBooter.main(ForkedBooter.java:418)
Caused by: java.net.SocketException: Operation not permitted
        at java.base/sun.nio.ch.Net.bind0(Native Method)
        at java.base/sun.nio.ch.Net.bind(Net.java:565)
        at java.base/sun.nio.ch.Net.bind(Net.java:554)
        at java.base/sun.nio.ch.NioSocketImpl.bind(NioSocketImpl.java:636)
        at java.base/java.net.ServerSocket.bind(ServerSocket.java:396)
        at java.base/java.net.ServerSocket.<init>(ServerSocket.java:283)
        at java.base/java.net.ServerSocket.<init>(ServerSocket.java:176)
        at de.neemann.digital.core.io.telnet.Server.<init>(Server.java:30)
        at de.neemann.digital.core.io.telnet.ServerHolder.getServer(ServerHolder.java:38)
        at de.neemann.digital.core.io.telnet.Telnet.init(Telnet.java:101)
        ... 27 more
[ERROR] Tests run: 1, Failures: 0, Errors: 1, Skipped: 0, Time elapsed: 2.01 s <<< FAILURE! - in de.neemann.digital.lang.TestExamplesLanguage
[ERROR] testDistExamples(de.neemann.digital.lang.TestExamplesLanguage)  Time elapsed: 2.01 s  <<< ERROR!
java.lang.Exception: errors testing files: 1
        at de.neemann.digital.lang.TestExamplesLanguage.testDistExamples(TestExamplesLanguage.java:23)
```
