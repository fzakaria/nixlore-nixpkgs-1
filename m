From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.irc: build fix for Python 3.11
Date: Tue, 05 Nov 2024 19:37:39 +0000
Message-ID: <353797.c2458008968@nixpkgs.nixlore.dev>
In-Reply-To: <353797@nixpkgs.nixlore.dev>
References: <353797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353797#issuecomment-2458008968
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 353797`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python311Packages.irc
- python311Packages.irc.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python311Packages.irc
- python311Packages.irc.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python311Packages.irc
- python311Packages.irc.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python311Packages.irc
- python311Packages.irc.dist

---

New error on darwin is:
```
irc-x86_64-darwin> ==================================== ERRORS ====================================
irc-x86_64-darwin> _____________ ERROR at setup of TestBot.test_reconnects_are_stable _____________
irc-x86_64-darwin>
irc-x86_64-darwin>     @pytest.fixture
irc-x86_64-darwin>     def disconnecting_server():
irc-x86_64-darwin>         """
irc-x86_64-darwin>         An IRC server that disconnects the client immediately.
irc-x86_64-darwin>         """
irc-x86_64-darwin>         # bind to localhost on an ephemeral port
irc-x86_64-darwin>         bind_address = 'localhost', 0
irc-x86_64-darwin>         try:
irc-x86_64-darwin> >           srv = irc.server.IRCServer(bind_address, DisconnectHandler)
irc-x86_64-darwin>
irc-x86_64-darwin> irc/tests/test_bot.py:95:
irc-x86_64-darwin> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
irc-x86_64-darwin> irc/server.py:490: in __init__
irc-x86_64-darwin>     super().__init__(*args, **kwargs)
irc-x86_64-darwin> /nix/store/flk91k2mv52kpl2kk51l1m2abdv8yili-python3-3.11.10/lib/python3.11/socketserver.py:456: in __init__
irc-x86_64-darwin>     self.server_bind()
irc-x86_64-darwin> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
irc-x86_64-darwin>
irc-x86_64-darwin> self = <irc.server.IRCServer object at 0x1102a6f10>
irc-x86_64-darwin>
irc-x86_64-darwin>     def server_bind(self):
irc-x86_64-darwin>         """Called by constructor to bind the socket.
irc-x86_64-darwin>
irc-x86_64-darwin>         May be overridden.
irc-x86_64-darwin>
irc-x86_64-darwin>         """
irc-x86_64-darwin>         if self.allow_reuse_address and hasattr(socket, "SO_REUSEADDR"):
irc-x86_64-darwin>             self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
irc-x86_64-darwin>         if self.allow_reuse_port and hasattr(socket, "SO_REUSEPORT"):
irc-x86_64-darwin>             self.socket.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
irc-x86_64-darwin> >       self.socket.bind(self.server_address)
irc-x86_64-darwin> E       socket.gaierror: [Errno 8] nodename nor servname provided, or not known
irc-x86_64-darwin>
irc-x86_64-darwin> /nix/store/flk91k2mv52kpl2kk51l1m2abdv8yili-python3-3.11.10/lib/python3.11/socketserver.py:472: gaierror
irc-x86_64-darwin>
irc-x86_64-darwin> During handling of the above exception, another exception occurred:
irc-x86_64-darwin>
irc-x86_64-darwin>     @pytest.fixture
irc-x86_64-darwin>     def disconnecting_server():
irc-x86_64-darwin>         """
irc-x86_64-darwin>         An IRC server that disconnects the client immediately.
irc-x86_64-darwin>         """
irc-x86_64-darwin>         # bind to localhost on an ephemeral port
irc-x86_64-darwin>         bind_address = 'localhost', 0
irc-x86_64-darwin>         try:
irc-x86_64-darwin>             srv = irc.server.IRCServer(bind_address, DisconnectHandler)
irc-x86_64-darwin>             threading.Thread(target=srv.serve_forever).start()
irc-x86_64-darwin>             yield srv
irc-x86_64-darwin>         finally:
irc-x86_64-darwin> >           srv.shutdown()
irc-x86_64-darwin> E           UnboundLocalError: cannot access local variable 'srv' where it is not associated with a value
irc-x86_64-darwin>
irc-x86_64-darwin> irc/tests/test_bot.py:99: UnboundLocalError
```
I assume the author does not have a darwin machine, as such i'll go ahead and merge this since it is a strict improvement
