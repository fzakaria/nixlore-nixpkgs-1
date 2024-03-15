From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: allow synapse to write to directories of unix socket paths
Date: Fri, 15 Mar 2024 17:42:41 +0000
Message-ID: <292473.r1939763727@nixpkgs.nixlore.dev>
In-Reply-To: <292473@nixpkgs.nixlore.dev>
References: <292473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292473#pullrequestreview-1939763727
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Previously configuring a unix socket in a directory not writable by synapse would fail.

So, I'm not sure if I'm misunderstanding here. To quote `systemd.exec(5)`:

> Paths listed in ReadWritePaths= are accessible from within the namespace with the same access modes as from outside of it.

So this doesn't seem to make that actually writable. And adding `/var/lib/foo` as http listener fails for me like this:

```
synapse.app._base: [sentinel] Error during startup
Traceback (most recent call last):
  File "/nix/store/rlfz7wh94920qgp26fxcsl66c0xbcnnb-matrix-synapse-1.101.0/lib/python3.11/site-packages/synapse/app/_base.py", line 258, in wrapper
    await cb(*args, **kwargs)
  File "/nix/store/rlfz7wh94920qgp26fxcsl66c0xbcnnb-matrix-synapse-1.101.0/lib/python3.11/site-packages/synapse/app/homeserver.py", line 370, in start
    await _base.start(hs)
  File "/nix/store/rlfz7wh94920qgp26fxcsl66c0xbcnnb-matrix-synapse-1.101.0/lib/python3.11/site-packages/synapse/app/_base.py", line 594, in start
    hs.start_listening()
  File "/nix/store/rlfz7wh94920qgp26fxcsl66c0xbcnnb-matrix-synapse-1.101.0/lib/python3.11/site-packages/synapse/app/homeserver.py", line 258, in start_listening
    self._listener_http(self.config, listener)
  File "/nix/store/rlfz7wh94920qgp26fxcsl66c0xbcnnb-matrix-synapse-1.101.0/lib/python3.11/site-packages/synapse/app/homeserver.py", line 147, in _listener_http
    ports = listen_http(
            ^^^^^^^^^^^^
  File "/nix/store/rlfz7wh94920qgp26fxcsl66c0xbcnnb-matrix-synapse-1.101.0/lib/python3.11/site-packages/synapse/app/_base.py", line 441, in listen_http
    ports = listen_unix(
            ^^^^^^^^^^^^
  File "/nix/store/rlfz7wh94920qgp26fxcsl66c0xbcnnb-matrix-synapse-1.101.0/lib/python3.11/site-packages/synapse/app/_base.py", line 388, in listen_unix
    cast(Port, reactor.listenUNIX(path, factory, backlog, mode, wantPID))
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bjlyhb4dapmp4f6njs4n8dz9dwj80vgy-python3-3.11.8-env/lib/python3.11/site-packages/twisted/internet/posixbase.py", line 265, in listenUNIX
    p.startListening()
  File "/nix/store/bjlyhb4dapmp4f6njs4n8dz9dwj80vgy-python3-3.11.8-env/lib/python3.11/site-packages/twisted/internet/unix.py", line 388, in startListening
    if not self.lockFile.lock():
           ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bjlyhb4dapmp4f6njs4n8dz9dwj80vgy-python3-3.11.8-env/lib/python3.11/site-packages/twisted/python/lockfile.py", line 157, in lock
    symlink(str(os.getpid()), self.name)
PermissionError: [Errno 13] Permission denied: '2795290' -> b'/var/lib/foo.lock'
```
