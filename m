From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Wed, 18 Nov 2026 20:22:11 +0000
Message-ID: <560397.rc4620255785@nixpkgs.nixlore.dev>
In-Reply-To: <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev> <560397.patch.649b7f1b814e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#discussion_r4620255785
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118202211.aKyYG3ntFsvdotSlZn0fkfsXXaLICLMhPUHvwARYQN8@z>

> diff --git a/nixos/modules/services/web-apps/suwayomi-server.nix b/nixos/modules/services/web-apps/suwayomi-server.nix
> @@ -179,65 +273,112 @@ in
> [...]
> -          Type = "simple";
> -          Restart = "on-failure";
> +      preStart = ''
> +        # Patch Jetbrains JCEF
> +        kcefDir=${serverDir}/bin/kcef
> +        rm -rf $kcefDir
> +        mkdir -p $kcefDir
> +        ln -fs ${cfg.package.jetbrains.jdk-21}/lib/openjdk/lib $kcefDir

Unfortunately, the server actually expects `libcef.so` to be in this directory explicitly.

As of right now, loading an extension that requires CEF leads to this error:
```
Exception while fetching data (/fetchSourceManga) : Can't load library: /maindata/srv/suwayomi/bin/kcef/libcef.so…

java.lang.UnsatisfiedLinkError: Can't load library: /maindata/srv/suwayomi/bin/kcef/libcef.so
	at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2422)
	at java.base/java.lang.Runtime.load0(Runtime.java:852)
	at java.base/java.lang.System.load(System.java:2026)
	at com.jetbrains.cef.JCefAppConfig$3.loadLibrary(JCefAppConfig.java:101)
	at suwayomi.tachidesk.server.util.CEFManager.initAsync(CEFManager.kt:153)
	at suwayomi.tachidesk.server.util.CEFManager.access$initAsync(CEFManager.kt:69)
	at suwayomi.tachidesk.server.util.CEFManager$init$1$1.invoke(CEFManager.kt:78)
	at suwayomi.tachidesk.server.util.CEFManager$init$1$1.invoke(CEFManager.kt:78)
	at suwayomi.tachidesk.server.ServerConfig$subscribeTo$2.invokeSuspend(ServerConfig.kt:1216)
	at suwayomi.tachidesk.server.ServerConfig$subscribeTo$2.invoke(ServerConfig.kt)
	at suwayomi.tachidesk.server.ServerConfig$subscribeTo$2.invoke(ServerConfig.kt)
	at suwayomi.tachidesk.server.ServerConfigKt$subscribeTo$1.invokeSuspend(ServerConfig.kt:87)
	at suwayomi.tachidesk.server.ServerConfigKt$subscribeTo$1.invoke(ServerConfig.kt)
	at suwayomi.tachidesk.server.ServerConfigKt$subscribeTo$1.invoke(ServerConfig.kt)
	at kotlinx.coroutines.flow.FlowKt__TransformKt$onEach$$inlined$unsafeTransform$1$2.emit(Emitters.kt:217)
	at kotlinx.coroutines.flow.StateFlowImpl.collect(StateFlow.kt:401)
	at kotlinx.coroutines.flow.ReadonlyStateFlow.collect(Share.kt)
	at kotlinx.coroutines.flow.FlowKt__TransformKt$onEach$$inlined$unsafeTransform$1.collect(SafeCollector.common.kt:112)
	at kotlinx.coroutines.flow.FlowKt__CollectKt.collect(Collect.kt:26)
	at kotlinx.coroutines.flow.FlowKt.collect(Unknown Source)
	at kotlinx.coroutines.flow.FlowKt__CollectKt$launchIn$1.invokeSuspend(Collect.kt:46)
	at kotlin.coroutines.jvm.internal.BaseContinuationImpl.resumeWith(ContinuationImpl.kt:34)
	at kotlinx.coroutines.DispatchedTask.run(DispatchedTask.kt:100)
	at kotlinx.coroutines.scheduling.CoroutineScheduler.runSafely(CoroutineScheduler.kt:586)
	at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.executeTask(CoroutineScheduler.kt:807)
	at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.runWorker(CoroutineScheduler.kt:717)
	at kotlinx.coroutines.scheduling.CoroutineScheduler$Worker.run(CoroutineScheduler.kt:704)
```

I think the only solution here is to copy much like we do with the webUI.
