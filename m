From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] treewide: replace `git` with `gitMinimal`
Date: Sun, 05 Jan 2025 12:35:19 +0000
Message-ID: <370895.c2571611474@nixpkgs.nixlore.dev>
In-Reply-To: <370895@nixpkgs.nixlore.dev>
References: <370895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370895#issuecomment-2571611474
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing `Build NixOS manual v2` CI job is unrelated:

```
2025-01-05T10:53:15.6515210Z gcc  -I.. -I.. -I. -g -O2 -I./libwc -I/nix/store/4mhjy1m8fwp45c0027lj6xalypn48qly-openssl-3.3.2-dev/include  -DUSE_UNICODE -I. -I./.. -DHAVE_CONFIG_H   -c -o ucs.o ucs.c
2025-01-05T10:53:15.8399615Z ............................................................................................................................................................................................s..s.s........................................................................................................................................................................................................................................................................................................................................................................................................................................................ss..............................................................................................................................................................................................................................................................................................................................................................................................E.......................s..............................................s..s.....................s..................................E.....................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................................
2025-01-05T10:53:15.8405447Z ======================================================================
2025-01-05T10:53:15.8406398Z ERROR: test_close_timeout_waiting_for_recv (tests.sync.test_connection.ClientConnectionTests.test_close_timeout_waiting_for_recv)
2025-01-05T10:53:15.8407365Z ----------------------------------------------------------------------
2025-01-05T10:53:15.8407908Z TimeoutError: timed out while closing connection
2025-01-05T10:53:15.8408230Z 
2025-01-05T10:53:15.8408513Z The above exception was the direct cause of the following exception:
2025-01-05T10:53:15.8408938Z 
2025-01-05T10:53:15.8409081Z Traceback (most recent call last):
2025-01-05T10:53:15.8409941Z   File "/build/source/tests/sync/test_connection.py", line 515, in test_close_timeout_waiting_for_recv
2025-01-05T10:53:15.8410687Z     self.connection.recv()
2025-01-05T10:53:15.8411773Z   File "/nix/store/dwavljas77ygk8dflpa8zz5v0d2h15k5-python3.12-websockets-13.1/lib/python3.12/site-packages/websockets/sync/connection.py", line 211, in recv
2025-01-05T10:53:15.8412961Z     raise self.protocol.close_exc from self.recv_exc
2025-01-05T10:53:15.8413676Z websockets.exceptions.ConnectionClosedOK: sent 1000 (OK); then received 1000 (OK)
2025-01-05T10:53:15.8414219Z 
2025-01-05T10:53:15.8414364Z ======================================================================
2025-01-05T10:53:15.8415248Z ERROR: test_writing_in_recv_events_fails (tests.sync.test_connection.ServerConnectionTests.test_writing_in_recv_events_fails)
2025-01-05T10:53:15.8416342Z Error when responding to incoming frames is correctly reported.
2025-01-05T10:53:15.8417094Z ----------------------------------------------------------------------
2025-01-05T10:53:15.8417670Z Traceback (most recent call last):
2025-01-05T10:53:15.8440822Z   File "/build/source/tests/sync/test_connection.py", line 752, in test_writing_in_recv_events_fails
2025-01-05T10:53:15.8441758Z     self.remote_connection.ping()
2025-01-05T10:53:15.8443782Z   File "/nix/store/dwavljas77ygk8dflpa8zz5v0d2h15k5-python3.12-websockets-13.1/lib/python3.12/site-packages/websockets/sync/connection.py", line 468, in ping
2025-01-05T10:53:15.8445136Z     with self.send_context():
2025-01-05T10:53:15.8445606Z          ^^^^^^^^^^^^^^^^^^^
2025-01-05T10:53:15.8446584Z   File "/nix/store/dbs6x9wv3q9mf90s2fx88bhwipvqx608-python3-3.12.8/lib/python3.12/contextlib.py", line 137, in __enter__
2025-01-05T10:53:15.8447641Z     return next(self.gen)
2025-01-05T10:53:15.8448083Z            ^^^^^^^^^^^^^^
2025-01-05T10:53:15.8449353Z   File "/nix/store/dwavljas77ygk8dflpa8zz5v0d2h15k5-python3.12-websockets-13.1/lib/python3.12/site-packages/websockets/sync/connection.py", line 745, in send_context
2025-01-05T10:53:15.8450940Z     raise self.protocol.close_exc from original_exc
2025-01-05T10:53:15.8451785Z websockets.exceptions.ConnectionClosedError: no close frame received or sent
2025-01-05T10:53:15.8452453Z 
2025-01-05T10:53:15.8452726Z ----------------------------------------------------------------------
2025-01-05T10:53:15.8453234Z Ran 1715 tests in 66.372s
2025-01-05T10:53:15.8453469Z 
2025-01-05T10:53:15.8453618Z FAILED (errors=2, skipped=9)
2025-01-05T10:53:15.9376345Z error: builder for '/nix/store/680r9i6pj21hw01farhwb6mcpbnqscx4-python3.12-websockets-13.1.drv' failed with exit code 1;
2025-01-05T10:53:15.9377273Z        last 25 log lines:
2025-01-05T10:53:15.9378322Z        >   File "/nix/store/dwavljas77ygk8dflpa8zz5v0d2h15k5-python3.12-websockets-13.1/lib/python3.12/site-packages/websockets/sync/connection.py", line 211, in recv
2025-01-05T10:53:15.9379519Z        >     raise self.protocol.close_exc from self.recv_exc
2025-01-05T10:53:15.9380386Z        > websockets.exceptions.ConnectionClosedOK: sent 1000 (OK); then received 1000 (OK)
2025-01-05T10:53:15.9381016Z        >
2025-01-05T10:53:15.9381302Z        > ======================================================================
2025-01-05T10:53:15.9382175Z        > ERROR: test_writing_in_recv_events_fails (tests.sync.test_connection.ServerConnectionTests.test_writing_in_recv_events_fails)
2025-01-05T10:53:15.9383444Z        > Error when responding to incoming frames is correctly reported.
2025-01-05T10:53:15.9384057Z        > ----------------------------------------------------------------------
2025-01-05T10:53:15.9384542Z        > Traceback (most recent call last):
2025-01-05T10:53:15.9385233Z        >   File "/build/source/tests/sync/test_connection.py", line 752, in test_writing_in_recv_events_fails
2025-01-05T10:53:15.9385928Z        >     self.remote_connection.ping()
2025-01-05T10:53:15.9387019Z        >   File "/nix/store/dwavljas77ygk8dflpa8zz5v0d2h15k5-python3.12-websockets-13.1/lib/python3.12/site-packages/websockets/sync/connection.py", line 468, in ping
2025-01-05T10:53:15.9388106Z        >     with self.send_context():
2025-01-05T10:53:15.9388470Z        >          ^^^^^^^^^^^^^^^^^^^
2025-01-05T10:53:15.9389274Z        >   File "/nix/store/dbs6x9wv3q9mf90s2fx88bhwipvqx608-python3-3.12.8/lib/python3.12/contextlib.py", line 137, in __enter__
2025-01-05T10:53:15.9390267Z        >     return next(self.gen)
2025-01-05T10:53:15.9390614Z        >            ^^^^^^^^^^^^^^
2025-01-05T10:53:15.9391689Z        >   File "/nix/store/dwavljas77ygk8dflpa8zz5v0d2h15k5-python3.12-websockets-13.1/lib/python3.12/site-packages/websockets/sync/connection.py", line 745, in send_context
2025-01-05T10:53:15.9392885Z        >     raise self.protocol.close_exc from original_exc
2025-01-05T10:53:15.9393562Z        > websockets.exceptions.ConnectionClosedError: no close frame received or sent
2025-01-05T10:53:15.9394156Z        >
2025-01-05T10:53:15.9394601Z        > ----------------------------------------------------------------------
2025-01-05T10:53:15.9395054Z        > Ran 1715 tests in 66.372s
2025-01-05T10:53:15.9395387Z        >
2025-01-05T10:53:15.9395657Z        > FAILED (errors=2, skipped=9)
2025-01-05T10:53:15.9396477Z        For full logs, run 'nix log /nix/store/680r9i6pj21hw01farhwb6mcpbnqscx4-python3.12-websockets-13.1.drv'.
2025-01-05T10:53:15.9470558Z error: 1 dependencies of derivation '/nix/store/rdkvb76ssk7p3ag8vwz5s2bxxg8mdjbv-python3.12-sphinx-autobuild-2024.09.19.drv' failed to build
2025-01-05T10:53:15.9488411Z error: 1 dependencies of derivation '/nix/store/55h4y7dy1f332w2hqda19xs98m0g5cp2-python3.12-aiohappyeyeballs-2.4.4.drv' failed to build
2025-01-05T10:53:16.3511505Z building '/nix/store/0gqkr737b8s1s5avpsw3v9jyrjyc5j6s-python3.12-pysocks-1.7.1.drv'...
2025-01-05T10:53:16.7622998Z building '/nix/store/z18limz61b9djxgsg55ydcgzcy3la566-python3.12-regex-2024.9.11.drv'...
2025-01-05T10:53:16.8292647Z error: 1 dependencies of derivation '/nix/store/v1lxy07jm0vl4wkqqx02pjxzn3yw6gvl-python3-3.12.8-env.drv' failed to build
2025-01-05T10:53:17.1571795Z building '/nix/store/sss2qj4crv162nj6wxi7w67r6svjg0k7-python3.12-trove-classifiers-2024.9.12.drv'...
2025-01-05T10:53:17.5634577Z building '/nix/store/va6vd3ywzh68bn59xi1qgkvqb6zvgkyy-rustc-bootstrap-wrapper-1.83.0.drv'...
2025-01-05T10:53:17.5730553Z error: 1 dependencies of derivation '/nix/store/zvnwm8x8spanyg816v4rihpn0pw2nrcf-source-salted-5q7p0a6igmj3.drv' failed to build
2025-01-05T10:53:17.8487534Z error: build of '/nix/store/9wjmr1ynjffsxq9hadm4sr3dvajz4h98-nixpkgs-manual.drv', '/nix/store/zvnwm8x8spanyg816v4rihpn0pw2nrcf-source-salted-5q7p0a6igmj3.drv' failed
2025-01-05T10:53:17.8610527Z ##[error]Process completed with exit code 1.
2025-01-05T10:53:17.8687777Z Post job cleanup.
```
