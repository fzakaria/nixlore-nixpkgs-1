From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Mon, 05 May 2025 18:33:18 +0000
Message-ID: <404187.r2815646009@nixpkgs.nixlore.dev>
In-Reply-To: <404187@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#pullrequestreview-2815646009
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! While on the branch, with the small correction of the folder, I can build and run the binary successfully. However, the tests fail with the following logs:
```
java.io.IOException: raw.githubusercontent.com
  at suwayomi.tachidesk.server.util.WebInterfaceManager$fetchServerMappingFile$2.invokeSuspend(WebInterfaceManager.kt:518)
  at suwayomi.tachidesk.server.util.WebInterfaceManager$fetchServerMappingFile$2.invoke(WebInterfaceManager.kt)
  at suwayomi.tachidesk.server.util.WebInterfaceManager$fetchServerMappingFile$2.invoke(WebInterfaceManager.kt)
  at suwayomi.tachidesk.server.util.WebInterfaceManager.executeWithRetry(WebInterfaceManager.kt:464)
  at suwayomi.tachidesk.server.util.WebInterfaceManager.executeWithRetry(WebInterfaceManager.kt:469)
  at suwayomi.tachidesk.server.util.WebInterfaceManager.access$executeWithRetry(WebInterfaceManager.kt:75)
  at suwayomi.tachidesk.server.util.WebInterfaceManager$executeWithRetry$1.invokeSuspend(WebInterfaceManager.kt)
  at kotlin.coroutines.jvm.internal.BaseContinuationImpl.resumeWith(ContinuationImpl.kt:33)
  at kotlinx.coroutines.DispatchedTask.run(DispatchedTask.kt:98)
  at kotlinx.coroutines.EventLoopImplBase.processNextEvent(EventLoop.common.kt:263)
  at kotlinx.coroutines.BlockingCoroutine.joinBlocking(Builders.kt:95)
  at kotlinx.coroutines.BuildersKt__BuildersKt.runBlocking(Builders.kt:69)
  at kotlinx.coroutines.BuildersKt.runBlocking(Unknown Source)
  at kotlinx.coroutines.BuildersKt__BuildersKt.runBlocking$default(Builders.kt:47)
  at kotlinx.coroutines.BuildersKt.runBlocking$default(Unknown Source)
  at suwayomi.tachidesk.server.JavalinSetup.javalinSetup$lambda$10(JavalinSetup.kt:52)
  at io.javalin.config.JavalinConfig$Companion.applyUserConfig(JavalinConfig.kt:107)
  at io.javalin.config.JavalinConfig.applyUserConfig(JavalinConfig.kt)
  at io.javalin.Javalin.create(Javalin.java:73)
  at suwayomi.tachidesk.server.JavalinSetup.javalinSetup(JavalinSetup.kt:45)
  at suwayomi.tachidesk.MainKt.main(Main.kt:15)
  at suwayomi.tachidesk.MainKt.main(Main.kt)
Caused by: java.net.UnknownHostException: raw.githubusercontent.com
  at java.base/java.net.InetAddress$CachedLookup.get(InetAddress.java:988)
  at java.base/java.net.InetAddress.getAllByName0(InetAddress.java:1818)
  at java.base/java.net.InetAddress.getAllByName(InetAddress.java:1688)
  ...
```
I don't know what could be the cause of this issue, but this made Ofbord timeout during the tests.

Moreover, I pushed a new commit on my PR to use `runTest` instead of `handleTest`, this will not change your PR but you should rebase once mine has been merged
