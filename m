From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: configure redis by default
Date: Sat, 05 Jul 2025 11:15:53 +0000
Message-ID: <421813.r2989854937@nixpkgs.nixlore.dev>
In-Reply-To: <421813@nixpkgs.nixlore.dev>
References: <421813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421813#pullrequestreview-2989854937
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This indeed breaks evaluation:
```

error:
       … while calling the 'isAttrs' builtin
         at /home/ma27/Projects/nixpkgs-hack/nixos/tests/all-tests.nix:23:8:
           22|     val:
           23|     if isAttrs val then
             |        ^
           24|       if hasAttr "test" val then

       … while evaluating the attribute 'drvPath'
         at /home/ma27/Projects/nixpkgs-hack/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `nodes.nextcloud.services.nextcloud.caching.redis' has conflicting definition values:
       - In `<unknown-file>': false
       - In `/home/ma27/Projects/nixpkgs-hack/nixos/modules/services/web-apps/nextcloud.nix': true
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.

```
