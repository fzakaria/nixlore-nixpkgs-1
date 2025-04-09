From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.*: torch.distributed is now enabled on darwin too
Date: Wed, 09 Apr 2025 02:11:29 +0000
Message-ID: <395602.c2788110546@nixpkgs.nixlore.dev>
In-Reply-To: <395602@nixpkgs.nixlore.dev>
References: <395602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395602#issuecomment-2788110546
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`skorch` failed with lots of

```
>           store = TCPStore("127.0.0.1", port=1234, world_size=1, is_master=True)
[1m[31mE           RuntimeError: The server socket has failed to listen on any local network address. port: 1234, useIpv6: 0, code: -48, name: EADDRINUSE, message: address already in use[0m

```

Which is probably because the test suite reuses the same port number (similar issue to what we see with `captum`). Sigh.
