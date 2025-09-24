From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: l2tp strongswan with networkmanager not working
Date: Wed, 24 Sep 2025 13:19:10 +0000
Message-ID: <375352.c3328398297@nixpkgs.nixlore.dev>
In-Reply-To: <375352@nixpkgs.nixlore.dev>
References: <375352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375352#issuecomment-3328398297
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the title of the bug, I'm seeing the same issue with pure IKEv2 transport mode:
```
Sep 24 16:12:56 snip charon-nm[630080]: 00[LIB] no files found matching '/etc/strongswan.conf'
Sep 24 16:12:56 snip charon-nm[630080]: 00[LIB] abort initialization due to invalid configuration
Sep 24 16:13:02 snip NetworkManager[1180]: <warn>  [1758719582.1601] vpn[SNIP]: starting: timed out waiting for the VPN to activate
```
So this is likely not specific to L2TP over IPsec but affects strongswan-nm generally, which would make sense to me.
