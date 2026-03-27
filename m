From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Fri, 27 Mar 2026 17:49:04 +0000
Message-ID: <404187.c4144259272@nixpkgs.nixlore.dev>
In-Reply-To: <404187@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#issuecomment-4144259272
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry but I still have the same issue. I think that this is caused by:
>
> ```
> machine # [   17.160422] tachidesk-server[908]: java.net.UnknownHostException: github.com
> machine # [   17.161612] tachidesk-server[908]:         at java.base/sun.nio.ch.NioSocketImpl.connect(NioSocketImpl.java:567)
> machine # [   17.163273] tachidesk-server[908]:         at java.base/java.net.SocksSocketImpl.connect(SocksSocketImpl.java:327)
> machine # [   17.164814] tachidesk-server[908]:         at java.base/java.net.Socket.connect(Socket.java:751)
> machine # [   17.166220] tachidesk-server[908]:         at java.base/sun.security.ssl.SSLSocketImpl.connect(SSLSocketImpl.java:304)
> machine # [   17.168087] tachidesk-server[908]:         at java.base/sun.security.ssl.BaseSSLSocketImpl.connect(BaseSSLSocketImpl.java:181)
> machine # [   17.169644] tachidesk-server[908]:         at java.base/sun.net.NetworkClient.doConnect(NetworkClient.java:183)
> machine # [   17.171086] tachidesk-server[908]:         at java.base/sun.net.www.http.HttpClient.openServer(HttpClient.java:531)
> machine # [   17.172490] tachidesk-server[908]:         at java.base/sun.net.www.http.HttpClient.openServer(HttpClient.java:636)
> machine # [   17.175091] tachidesk-server[908]:         at java.base/sun.net.www.protocol.https.HttpsClient.<init>(HttpsClient.java:264)
> ```
>
> when launching the test `without-auth`

Are you sure you updated your local clone? The issue was due to the config file being read-only and the configuration migrations not running through. The `api.github.com` requests are the Program trying to download the WebUI from the web, which in NixOS Tests is not possible.
