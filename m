From: "evilbulgarian" <evilbulgarian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard peer fails to connect after upgrade from 23.05 ot 23.11 ( unstable )
Date: Mon, 30 Oct 2023 17:00:10 +0000
Message-ID: <264076.c1785667943@nixpkgs.nixlore.dev>
In-Reply-To: <264076@nixpkgs.nixlore.dev>
References: <264076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264076#issuecomment-1785667943
X-GitHub-Login: evilbulgarian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Name or service not known: `vpn.aresgate.net:51820'
> 
> Looks like it's starting before the network is up. However, fixing the dependency or waiting a bit longer would probably still fail it if not connected to the Internet, and not automatically start when connected to the Internet... I think there is an option to reevaluate the endpoint for dynamic dns sceanrios, which might do retries? (On phone, sorry.)

Thanks, yeah I already have both of those options enabled without success:

```
persistentKeepalive = 25;
dynamicEndpointRefreshRestartSeconds = 5;
```
