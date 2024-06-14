From: "mem101296" <mem101296@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure:
Date: Fri, 14 Jun 2024 16:00:39 +0000
Message-ID: <319850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319850
X-GitHub-Login: mem101296
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When attempting to update this error occurs:

```
❯ sudo nixos-rebuild switch  --flake .#unus
warning: input 'flake-utils' has an override for a non-existent input 'nixpkgs-lib'
building the system configuration...
warning: input 'flake-utils' has an override for a non-existent input 'nixpkgs-lib'
error:
       … while calling the 'head' builtin

         at /nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/dydg48djlykksz8cxq0xjplyxpa9pvf4-source/lib/modules.nix:809:9:

          808|     in warnDeprecation opt //
          809|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          810|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: getting status of '/nix/store/yj1wxm9hh8610iyzqnz75kvs6xl8j3my-source': No such file or directory
```

I have ran all these in an attempt to resolve:

`sudo nix-store --repair --verify --check-contents`

`nix flake update`

`nix-store --gc -d`


This entry is within flake.lock

```
"systems_3": {
   "locked": {
          "lastModified": 1681028828,
           "narHash": "sha256-Vy1rq5AaRuLzOxct8nz4T6wlgyUR7zLU309k9mBC768=",
           "path": "/nix/store/yj1wxm9hh8610iyzqnz75kvs6xl8j3my-source",
           "rev": "da67096a3b9bf56a91d16901293e51ba5b49a27e",
           "type": "path"
   },
   "original": {
           "id": "systems",
           "type": "indirect"
    }
},
```

Not sure what's causing this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319850
