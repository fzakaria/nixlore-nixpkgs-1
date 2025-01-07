From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: fix test errors
Date: Tue, 07 Jan 2025 15:40:32 +0000
Message-ID: <371815.c2575607993@nixpkgs.nixlore.dev>
In-Reply-To: <371815@nixpkgs.nixlore.dev>
References: <371815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371815#issuecomment-2575607993
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, I am getting this error now on master branch:

```bash
error: builder for '/nix/store/n5dqkqrr2gmzmlmlj6hf54ci9vd0p8am-matrix-synapse-1.121.1.drv' failed with exit code 1;
       last 25 log lines:
       >   File "/nix/store/60yi01wql4dnn1fwzk6ivp9d4h4yqy4y-python3.12-twisted-24.11.0/lib/python3.12/site-packages/twisted/logger/_observer.py", line 81, in __call__
       >     observer(event)
       >   File "/nix/store/60yi01wql4dnn1fwzk6ivp9d4h4yqy4y-python3.12-twisted-24.11.0/lib/python3.12/site-packages/twisted/logger/_legacy.py", line 90, in __call__
       >     self.legacyObserver(event)
       >   File "/nix/store/60yi01wql4dnn1fwzk6ivp9d4h4yqy4y-python3.12-twisted-24.11.0/lib/python3.12/site-packages/twisted/trial/_dist/workertrial.py", line 44, in emit
       >     self.protocol.callRemote(managercommands.TestWrite, out=text)
       >   File "/nix/store/60yi01wql4dnn1fwzk6ivp9d4h4yqy4y-python3.12-twisted-24.11.0/lib/python3.12/site-packages/twisted/protocols/amp.py", line 951, in callRemote
       >     return co._doCommand(self)
       >   File "/nix/store/60yi01wql4dnn1fwzk6ivp9d4h4yqy4y-python3.12-twisted-24.11.0/lib/python3.12/site-packages/twisted/protocols/amp.py", line 1973, in _doCommand
       >     d = proto._sendBoxCommand(
       >   File "/nix/store/60yi01wql4dnn1fwzk6ivp9d4h4yqy4y-python3.12-twisted-24.11.0/lib/python3.12/site-packages/twisted/protocols/amp.py", line 884, in _sendBoxCommand
       >     box._sendTo(self.boxSender)
       >   File "/nix/store/60yi01wql4dnn1fwzk6ivp9d4h4yqy4y-python3.12-twisted-24.11.0/lib/python3.12/site-packages/twisted/protocols/amp.py", line 713, in _sendTo
       >     proto.sendBox(self)
       >   File "/nix/store/60yi01wql4dnn1fwzk6ivp9d4h4yqy4y-python3.12-twisted-24.11.0/lib/python3.12/site-packages/twisted/protocols/amp.py", line 2358, in sendBox
       >     self.transport.write(box.serialize())
       >   File "/nix/store/60yi01wql4dnn1fwzk6ivp9d4h4yqy4y-python3.12-twisted-24.11.0/lib/python3.12/site-packages/twisted/protocols/amp.py", line 692, in serialize
       >     raise TooLong(False, True, v, k)
       > twisted.protocols.amp.TooLong:
       >
       > tests.storage.databases.main.test_events_worker.DatabaseOutageTestCase.test_recovery
       > -------------------------------------------------------------------------------
       > Ran 3914 tests in 233.667s
       >
       > FAILED (skips=180, errors=4, successes=3730)
       For full logs, run 'nix log /nix/store/n5dqkqrr2gmzmlmlj6hf54ci9vd0p8am-matrix-synapse-1.121.1.drv'.
error: 1 dependencies of derivation '/nix/store/j583q4x31jg3armyi2v275bnax629jr3-matrix-synapse-wrapped-1.121.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rcf97qnf5fhk637pkvif5irbbjyz140w-matrix-synapse-wrapped-1.121.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fb43vf2l2h2b9c7wzpsa933pqr347ld4-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/933xfvia40zz1q2w3v64f0aaw6qkwrd9-matrix-synapse-register_new_matrix_user.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jl1rzc77d4njxy90yj276p3kb2wzcwnj-matrix-synapse-wrapped-1.121.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zibvzsxjcqh1hhqj0v11sbrzblggrl3w-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/s6fyp8n1kqjyazrav46him6hxl7h5vda-unit-matrix-synapse.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/whwvph8qjcfcbbb70a7mgmx0ppg9bq6i-nixos-system-nixos-25.05.20250107.5634f52.drv' failed to build
```

Thanks so much for the great effort to get this fixed!
