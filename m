From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: update redis host and port configurations
Date: Tue, 28 May 2024 11:38:29 +0000
Message-ID: <289582.r2082536183@nixpkgs.nixlore.dev>
In-Reply-To: <289582@nixpkgs.nixlore.dev>
References: <289582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289582#pullrequestreview-2082536183
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks `nixosTests.mastodon.remote-databases` ...

```
vm-test-run-mastodon-remote-postgresql> server # [  101.929081] run-streaming.sh[1351]: ERR! Redis Client Error! Error: connect ECONNREFUSED 127.0.0.1:6379
vm-test-run-mastodon-remote-postgresql> server # [  101.930220] run-streaming.sh[1351]: ERR! Redis Client Error!     at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1605:16)
vm-test-run-mastodon-remote-postgresql> server # [  101.931357] run-streaming.sh[1351]: ERR! Redis Client Error!  Error: connect ECONNREFUSED 127.0.0.1:6379
vm-test-run-mastodon-remote-postgresql> server # [  101.931958] run-streaming.sh[1351]: ERR! Redis Client Error!     at TCPConnectWrap.afterConnect [as oncomplete] (node:net:1605:16) {
vm-test-run-mastodon-remote-postgresql> server # [  101.932731] run-streaming.sh[1351]: ERR! Redis Client Error!   errno: -111,
vm-test-run-mastodon-remote-postgresql> server # [  101.933192] run-streaming.sh[1351]: ERR! Redis Client Error!   code: 'ECONNREFUSED',
vm-test-run-mastodon-remote-postgresql> server # [  101.933902] run-streaming.sh[1351]: ERR! Redis Client Error!   syscall: 'connect',
vm-test-run-mastodon-remote-postgresql> server # [  101.934586] run-streaming.sh[1351]: ERR! Redis Client Error!   address: '127.0.0.1',
vm-test-run-mastodon-remote-postgresql> server # [  101.935212] run-streaming.sh[1351]: ERR! Redis Client Error!   port: 6379
vm-test-run-mastodon-remote-postgresql> server # [  101.935838] run-streaming.sh[1351]: ERR! Redis Client Error! }
```
