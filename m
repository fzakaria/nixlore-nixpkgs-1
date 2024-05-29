From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: update redis host and port configurations
Date: Wed, 29 May 2024 09:13:43 +0000
Message-ID: <289582.c2136932375@nixpkgs.nixlore.dev>
In-Reply-To: <289582@nixpkgs.nixlore.dev>
References: <289582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289582#issuecomment-2136932375
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now the standard test fails at eval...

Can you please check for the tests to work before pushing? Makes review easier.

```
$ nix build .#nixosTests.mastodon.standard -L
error:
       … while evaluating a branch condition

         at /nix/store/wqil6dm92m92x2ksqkd6a2m8q7hml6l2-source/nixos/tests/all-tests.nix:21:5:

           20|   discoverTests = val:
           21|     if isAttrs val
             |     ^
           22|     then

       … while calling the 'isAttrs' builtin

         at /nix/store/wqil6dm92m92x2ksqkd6a2m8q7hml6l2-source/nixos/tests/all-tests.nix:21:8:

           20|   discoverTests = val:
           21|     if isAttrs val
             |        ^
           22|     then

       (stack trace truncated; use '--show-trace' to show the full trace)

       error:
       Failed assertions:
       - `services.mastodon.redis.enableUnixSocket` needs to be disabled if
         `services.mastodon.redis.host` and `services.mastodon.redis.port` is used.
```
