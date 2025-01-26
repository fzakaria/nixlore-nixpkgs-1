From: "clarktsiory" <clarktsiory@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] briar-desktop: 0.6.0 -> 0.6.1
Date: Sun, 26 Jan 2025 13:02:02 +0000
Message-ID: <316361.c2614409840@nixpkgs.nixlore.dev>
In-Reply-To: <316361@nixpkgs.nixlore.dev>
References: <316361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316361#issuecomment-2614409840
X-GitHub-Login: clarktsiory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now needs to be a bump from 0.6.0 to 0.6.2, as the download page suggests : https://briarproject.org/download-briar-desktop/

I managed to get the app starting and running by simply changing the version and hash, but it is not usable, reporting that it cannot connect to the Internet.

I get logs related with the unpatched Tor binaries reported by @onny : 
```
2025-01-26 13:39:26,903 [pool-1-thread-3] WARN  o.b.bramble.plugin.PluginManagerImpl - Plugin org.briarproject.bramble.tor did not start
2025-01-26 13:39:26,904 [pool-1-thread-3] WARN  o.b.bramble.plugin.PluginManagerImpl - org.briarproject.bramble.api.plugin.PluginException: java.io.IOException
org.briarproject.bramble.api.plugin.PluginException: java.io.IOException
	at org.briarproject.bramble.plugin.tor.TorPlugin.start(TorPlugin.java:200)
	at org.briarproject.bramble.plugin.PluginManagerImpl$PluginStarter.run(PluginManagerImpl.java:232)
	at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
	at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
	at java.base/java.lang.Thread.run(Thread.java:1583)
Caused by: java.io.IOException: null
	at org.briarproject.onionwrapper.AbstractTorWrapper.waitForTorToStart(AbstractTorWrapper.java:346)
	at org.briarproject.onionwrapper.AbstractTorWrapper.start(AbstractTorWrapper.java:161)
	at org.briarproject.onionwrapper.UnixTorWrapper.start(UnixTorWrapper.java:14)
	at org.briarproject.bramble.plugin.tor.TorPlugin.start(TorPlugin.java:194)
	... 4 common frames omitted
```

But I have no idea how to debug this issue, could someone look it up ?
