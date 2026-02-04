From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 04 Feb 2026 13:53:07 +0000
Message-ID: <404187.c3847594113@nixpkgs.nixlore.dev>
In-Reply-To: <404187@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#issuecomment-3847594113
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All the changes are fine for me, it just need the tests to be fixed and everything should be okay: (log of tests below)
```
machine # [   25.038787] tachidesk-server[1049]: 13:51:05.132 [main] ERROR suwayomi.tachidesk.server.util.WebInterfaceManager setupWebUI(flavor= WebUI, servedFlavor= WebUI) -- Failed to setup the webUI. Unable to start the server with a served webUI, change the settings to startwithout one. Stopping the server now...
machine # [   25.041231] tachidesk-server[1049]: java.lang.Exception: Unable to setup a webUI
machine # [   25.041796] tachidesk-server[1049]:        at suwayomi.tachidesk.server.util.WebInterfaceManager.doInitialSetup(WebInterfaceManager.kt:336)
machine # [   25.042673] tachidesk-server[1049]:        at suwayomi.tachidesk.server.util.WebInterfaceManager.doInitialSetup$default(WebInterfaceManager.kt:290)
machine # [   25.043537] tachidesk-server[1049]:        at suwayomi.tachidesk.server.util.WebInterfaceManager.setupWebUI(WebInterfaceManager.kt:277)
machine # [   25.044299] tachidesk-server[1049]:        at suwayomi.tachidesk.server.JavalinSetup$javalinSetup$app$1$1.invokeSuspend(JavalinSetup.kt:65)
machine # [   25.046145] tachidesk-server[1049]:        at kotlin.coroutines.jvm.internal.BaseContinuationImpl.resumeWith(ContinuationImpl.kt:33)
machine # [   25.046975] tachidesk-server[1049]:        at kotlinx.coroutines.DispatchedTask.run(DispatchedTask.kt:100)
machine # [   25.047663] tachidesk-server[1049]:        at kotlinx.coroutines.EventLoopImplBase.processNextEvent(EventLoop.common.kt:263)
machine # [   25.048386] tachidesk-server[1049]:        at kotlinx.coroutines.BlockingCoroutine.joinBlocking(Builders.kt:94)
machine # [   25.049054] tachidesk-server[1049]:        at kotlinx.coroutines.BuildersKt__BuildersKt.runBlocking(Builders.kt:70)
machine # [   25.049755] tachidesk-server[1049]:        at kotlinx.coroutines.BuildersKt.runBlocking(Unknown Source)
machine # [   25.050401] tachidesk-server[1049]:        at kotlinx.coroutines.BuildersKt__BuildersKt.runBlocking$default(Builders.kt:48)
machine # [   25.051116] tachidesk-server[1049]:        at kotlinx.coroutines.BuildersKt.runBlocking$default(Unknown Source)
machine # [   25.051804] tachidesk-server[1049]:        at suwayomi.tachidesk.server.JavalinSetup.javalinSetup$lambda$10(JavalinSetup.kt:64)
machine # [   25.052582] tachidesk-server[1049]:        at io.javalin.config.JavalinConfig$Companion.applyUserConfig(JavalinConfig.kt:107)
machine # [   25.053356] tachidesk-server[1049]:        at io.javalin.config.JavalinConfig.applyUserConfig(JavalinConfig.kt)
machine # [   25.057565] tachidesk-server[1049]:        at io.javalin.Javalin.create(Javalin.java:73)
machine # [   25.060064] tachidesk-server[1049]:        at suwayomi.tachidesk.server.JavalinSetup.javalinSetup(JavalinSetup.kt:55)
machine # [   25.061972] tachidesk-server[1049]:        at suwayomi.tachidesk.MainKt.main(Main.kt:15)
machine # [   25.063887] tachidesk-server[1049]:        at suwayomi.tachidesk.MainKt.main(Main.kt)
machine # [   25.079146] tachidesk-server[1049]: 13:51:05.172 [main] INFO suwayomi.tachidesk.server.util.AppExit -- Shutting Down Suwayomi-Server. Goodbye!
machine # [   25.129457] systemd[1]: suwayomi-server.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
machine # [   25.132761] systemd[1]: suwayomi-server.service: Failed with result 'exit-code'.
```
