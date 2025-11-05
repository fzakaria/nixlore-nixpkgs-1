From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 05 Nov 2025 15:20:55 +0000
Message-ID: <404187.c3491854449@nixpkgs.nixlore.dev>
In-Reply-To: <404187@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#issuecomment-3491854449
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even without the NixOS module I currently  have trouble with the resulting binary that outputs:
```
16:20:19.658 [Thread-0] INFO suwayomi.tachidesk.server.ServerSetup -- Starting Android Main Loop
16:20:19.726 [main] ERROR suwayomi.tachidesk.server.ServerSetup -- unhandled exception
java.lang.ExceptionInInitializerError: null
        at suwayomi.tachidesk.server.ServerSetupKt.applicationSetup(ServerSetup.kt:180)
        at suwayomi.tachidesk.MainKt.main(Main.kt:14)
        at suwayomi.tachidesk.MainKt.main(Main.kt)
Caused by: com.typesafe.config.ConfigException$Missing: merge of hardcoded value,compat-reference.conf @ jar:file:/nix/store/686w1s9279q85zdcrqs3lglgi4plg267-suwayomi-server-2.1.1867/share/suwayomi-server/Suwayomi-Server-v2.1.1867.jar!/compat-reference.conf: 1: No configuration setting found for key 'server'
        at com.typesafe.config.impl.SimpleConfig.findKeyOrNull(SimpleConfig.java:157)
        at com.typesafe.config.impl.SimpleConfig.findKey(SimpleConfig.java:150)
        at com.typesafe.config.impl.SimpleConfig.findOrNull(SimpleConfig.java:177)
        at com.typesafe.config.impl.SimpleConfig.find(SimpleConfig.java:189)
        at com.typesafe.config.impl.SimpleConfig.find(SimpleConfig.java:194)
        at com.typesafe.config.impl.SimpleConfig.getString(SimpleConfig.java:251)
        at xyz.nulldev.ts.config.LoggingKt.debugLogsEnabled(Logging.kt:139)
        at xyz.nulldev.ts.config.ConfigManager.loadConfigs(ConfigManager.kt:84)
        at xyz.nulldev.ts.config.ConfigManager.<init>(ConfigManager.kt:30)
        at xyz.nulldev.ts.config.GlobalConfigManager.<init>(ConfigManager.kt:180)
        at xyz.nulldev.ts.config.GlobalConfigManager.<clinit>(ConfigManager.kt)
        ... 3 common frames omitted
```
at each execution
