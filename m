From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] send: 3.4.23 -> 3.4.25
Date: Sat, 26 Apr 2025 19:29:00 +0000
Message-ID: <402098.r2796371571@nixpkgs.nixlore.dev>
In-Reply-To: <402098@nixpkgs.nixlore.dev>
References: <402098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402098#pullrequestreview-2796371571
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`send` with node 22
```
----- Native stack trace -----

 1: 0xe93623 node::Assert(node::AssertionInfo const&) [/nix/store/5z0wi8qwah6y9cv3na0fgjzbk9ihh1pz-nodejs-22.14.0/bin/node]
 2: 0xe9c769  [/nix/store/5z0wi8qwah6y9cv3na0fgjzbk9ihh1pz-nodejs-22.14.0/bin/node]
 3: 0x7fb9acdcf5e2

----- JavaScript stack trace -----

1: /nix/store/82azip09ap3gny3913fxiv3j24mgja3n-send-3.4.23/lib/node_modules/send/node_modules/esm/esm.js:1:34535
2: /nix/store/82azip09ap3gny3913fxiv3j24mgja3n-send-3.4.23/lib/node_modules/send/node_modules/esm/esm.js:1:34176
3: /nix/store/82azip09ap3gny3913fxiv3j24mgja3n-send-3.4.23/lib/node_modules/send/node_modules/esm/esm.js:1:34506
4: /nix/store/82azip09ap3gny3913fxiv3j24mgja3n-send-3.4.23/lib/node_modules/send/node_modules/esm/esm.js:1:173374
5: /nix/store/82azip09ap3gny3913fxiv3j24mgja3n-send-3.4.23/lib/node_modules/send/node_modules/esm/esm.js:1:173420
6: /nix/store/82azip09ap3gny3913fxiv3j24mgja3n-send-3.4.23/lib/node_modules/send/node_modules/esm/esm.js:1:173521
7: /nix/store/82azip09ap3gny3913fxiv3j24mgja3n-send-3.4.23/lib/node_modules/send/node_modules/esm/esm.js:1:258942
8: /nix/store/82azip09ap3gny3913fxiv3j24mgja3n-send-3.4.23/lib/node_modules/send/node_modules/esm/esm.js:1:261569
9: e (/nix/store/82azip09ap3gny3913fxiv3j24mgja3n-send-3.4.23/lib/node_modules/send/node_modules/esm/esm.js:1:262673)
10: get (/nix/store/82azip09ap3gny3913fxiv3j24mgja3n-send-3.4.23/lib/node_modules/send/node_modules/esm/esm.js:1:262740)
```

Related: https://github.com/standard-things/esm/issues/931

Since this issue is caused by `send`'s dependency on `esm`, and `esm` has already been archived, I agree with the decision to pin Node to version 20.

Reviewed-by: Moraxyc <Moraxyc@users.noreply.github.com>
