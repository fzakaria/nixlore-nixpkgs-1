From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.aiogram: 3.12.0 -> 3.13.0
Date: Fri, 13 Sep 2024 11:31:04 +0000
Message-ID: <341517.c2348717711@nixpkgs.nixlore.dev>
In-Reply-To: <341517@nixpkgs.nixlore.dev>
References: <341517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341517#issuecomment-2348717711
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin:
```sh
aiogram> host = '127.0.0.1', port = 0, family = <AddressFamily.AF_INET: 2>
aiogram>
aiogram>     def get_port_socket(
aiogram>         host: str, port: int, family: socket.AddressFamily
aiogram>     ) -> socket.socket:
aiogram>         s = socket.socket(family, socket.SOCK_STREAM)
aiogram>         if REUSE_ADDRESS:
aiogram>             # Windows has different semantics for SO_REUSEADDR,
aiogram>             # so don't set it. Ref:
aiogram>             # https://docs.microsoft.com/en-us/windows/win32/winsock/using-so-reuseaddr-and-so-exclusiveaddruse
aiogram>             s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
aiogram> >       s.bind((host, port))
aiogram> E       PermissionError: [Errno 1] Operation not permitted
```
Please add `__darwinAllowLocalNetworking = true;`.
