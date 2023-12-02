From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: caddy tls internal not working
Date: Sat, 02 Dec 2023 20:30:35 +0000
Message-ID: <270297.c1837246812@nixpkgs.nixlore.dev>
In-Reply-To: <270297@nixpkgs.nixlore.dev>
References: <270297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270297#issuecomment-1837246812
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The caddy team to the rescue....

It seems like the messages during startup are not that critical at all. After all caddy does start up.

The whole problem was on the client side not building a proper request with correct SNI. This works as expected.

```
$ curl -k --resolve example.org:443:127.0.0.1 https://example.org
OK
```

So all is good :-)
Sorry for the noise.
