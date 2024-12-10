From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockstream-electrs: init at 0.4.1-unstable-2024-11-25
Date: Tue, 10 Dec 2024 23:53:19 +0000
Message-ID: <318195.c2533249943@nixpkgs.nixlore.dev>
In-Reply-To: <318195@nixpkgs.nixlore.dev>
References: <318195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318195#issuecomment-2533249943
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update 0.4.1-unstable-2024-09-30 -> 0.4.1-unstable-2024-11-25
- Remove `bitcoind-v28.patch` since my PR landed
- Gate `preCheck` on `doCheck` so non-x86_64-linux doesn't accidentally break when it can't build the `bitcoind` and `electrum` integration test dependencies.

```diff
-  preCheck = ''
+  preCheck = lib.optionalString doCheck ''
     export BITCOIND_EXE=${bitcoind}/bin/bitcoind
     export ELECTRUMD_EXE=${electrum}/bin/electrum
   '';

```
