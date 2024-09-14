From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: enable tests
Date: Sat, 14 Sep 2024 04:37:09 +0000
Message-ID: <338867.c2350830931@nixpkgs.nixlore.dev>
In-Reply-To: <338867@nixpkgs.nixlore.dev>
References: <338867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338867#issuecomment-2350830931
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86_64-linux, `nix build github:nixos/nixpkgs/2e877812edf1581cc8df065feb57ed704d6fb7e6#calibre --rebuild --no-link` fails ~50% of the time

```
======================================================================
FAIL: test_websocket_basic (calibre.srv.tests.web_sockets.WebSocketTest.test_websocket_basic)
Test basic interaction with the websocket server
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/calibre-7.16.0/src/calibre/srv/tests/web_sockets.py", line 282, in test_websocket_basic
    isf_test(frags, close_code=INCONSISTENT_DATA, send_close=False, ignore_send_failures=True)
  File "/build/calibre-7.16.0/src/calibre/srv/tests/web_sockets.py", line 219, in simple_test
    self.assertGreaterEqual(len(control_frames), 1)
AssertionError: 0 not greater than or equal to 1

Stdout:
calibre server listening on 127.0.0.1:39505
Too large control frame from client
RSV bits set in frame from client
RSV bits set in frame from client
RSV bits set in frame from client
RSV bits set in frame from client
RSV bits set in frame from client
RSV bits set in frame from client
Unknown OPCODE from client: 3
Unknown OPCODE from client: 4
Unknown OPCODE from client: 5
Unknown OPCODE from client: 6
Unknown OPCODE from client: 7
Unknown OPCODE from client: 11
Unknown OPCODE from client: 12
Unknown OPCODE from client: 13
Unknown OPCODE from client: 14
Unknown OPCODE from client: 15
Fragmented control frame from client
Fragmented control frame from client
Too large control frame from client
Client sent continuation frame with no message to continue
Client sent continuation frame with no message to continue
Client sent continuation frame with no message to continue
Client sent continuation frame with non-zero opcode
Client sent undecodeable UTF-8
Client sent undecodeable UTF-8

----------------------------------------------------------------------
Ran 332 tests in 25.258s

FAILED (failures=1, skipped=9)
```
