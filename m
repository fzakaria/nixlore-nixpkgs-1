From: "tanordheim" <tanordheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Thu, 03 Jul 2025 07:56:17 +0000
Message-ID: <419026.c3031266695@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3031266695
X-GitHub-Login: tanordheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This Rider version doesn't work for me on aarch64, not sure its a packaging issue or a Rider release issue - but I can't really see any YouTrack issues implying its a release issue. Startup fails with:

```
System directory: file:////home/trond/.cache/JetBrains/Rider2025.1
Config directory: file:////home/trond/.config/JetBrains/Rider2025.1
Log directory: file:////home/trond/.cache/JetBrains/Rider2025.1/log
Debug | ByteBufferAsyncProcessor  | 53:DefaultDispatcher-worker-14 | PAUSE ('Socket not connected') :: {id = FrontendToBackend/Sender, state = 'Initialized'}
Debug | Server                    | 65:FrontendToBackend | FrontendToBackend: listening /127.0.0.1:33947
2025-07-03 09:52:29,723 [   1063] SEVERE - #c.j.r.p.ReSharperProcess - Rider host (PID = 16645) has unexpectedly exited with exit code 134.
com.intellij.openapi.diagnostic.RuntimeExceptionWithAttachments: java.lang.Throwable
        at com.intellij.idea.IdeaLogger.error(IdeaLogger.java:114)
        at com.intellij.openapi.diagnostic.Logger.error(Logger.java:387)
        at com.jetbrains.rider.protocol.ReSharperProcessBase$start$processListener$1.processTerminated(ReSharperProcessBase.kt:570)
        at com.intellij.execution.process.ProcessHandler$2.processTerminated(ProcessHandler.java:262)
        at com.intellij.execution.process.ProcessHandler.lambda$notifyTerminated$2(ProcessHandler.java:207)
        at com.intellij.execution.process.ProcessHandler$TasksRunner.execute(ProcessHandler.java:325)
        at com.intellij.execution.process.ProcessHandler.notifyTerminated(ProcessHandler.java:190)
        at com.intellij.execution.process.ProcessHandler.notifyProcessTerminated(ProcessHandler.java:186)
        at com.intellij.execution.process.BaseProcessHandler.onOSProcessTerminated(BaseProcessHandler.java:74)
        at com.intellij.execution.process.BaseOSProcessHandler$1.lambda$startNotified$0(BaseOSProcessHandler.java:82)
        at com.intellij.execution.process.ProcessWaitFor.lambda$new$0(ProcessWaitFor.java:45)
        at com.intellij.util.ConcurrencyUtil.runUnderThreadName(ConcurrencyUtil.java:249)
        at com.intellij.execution.process.ProcessWaitFor.lambda$new$1(ProcessWaitFor.java:23)
        at java.base/java.util.concurrent.Executors$RunnableAdapter.call(Executors.java:572)
        at java.base/java.util.concurrent.FutureTask.run(FutureTask.java:317)
        at com.intellij.util.concurrency.ChildContext$runInChildContext$1.invoke(propagation.kt:102)
        at com.intellij.util.concurrency.ChildContext$runInChildContext$1.invoke(propagation.kt:102)
        at com.intellij.util.concurrency.ChildContext.runInChildContext(propagation.kt:108)
        at com.intellij.util.concurrency.ChildContext.runInChildContext(propagation.kt:102)
        at com.intellij.util.concurrency.ContextRunnable.run(ContextRunnable.java:27)
        at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
        at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:735)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1$1.run(Executors.java:732)
        at java.base/java.security.AccessController.doPrivileged(AccessController.java:400)
        at java.base/java.util.concurrent.Executors$PrivilegedThreadFactory$1.run(Executors.java:732)
        at java.base/java.lang.Thread.run(Thread.java:1583)
Caused by: java.lang.Throwable
        ... 27 more
```

The IDE opens after that, but its stuck trying to start the resharper process and is otherwise unresponsive.
