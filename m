From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.aioxmpp: fix tests
Date: Wed, 14 May 2025 02:28:24 +0000
Message-ID: <406835.c2878451854@nixpkgs.nixlore.dev>
In-Reply-To: <406835@nixpkgs.nixlore.dev>
References: <406835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406835#issuecomment-2878451854
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
self = <ServerThread(Thread-2, initial)>
ctx = <OpenSSL.SSL.Context object at 0x104166e90>, port = 12346
loop = <_UnixSelectorEventLoop running=False closed=False debug=False>
queue = <Queue at 0x104167110 maxsize=0>

    def __init__(self, ctx, port, loop, queue):
        super().__init__()
        self._logger = logging.getLogger("ServerThread")
        self._ctx = ctx
        self._socket = socket.socket(
            socket.AF_INET,
            socket.SOCK_STREAM,
            0,
        )
        self._socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
>       self._socket.bind(("127.0.0.1", port))
E       PermissionError: [Errno 1] Operation not permitted
```
probably needs darwinAllowLocalNetworking
