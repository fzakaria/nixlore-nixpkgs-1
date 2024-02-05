From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Add UNIX domain socket listener support
Date: Mon, 05 Feb 2024 08:45:02 +0000
Message-ID: <286172.c1926477333@nixpkgs.nixlore.dev>
In-Reply-To: <286172@nixpkgs.nixlore.dev>
References: <286172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286172#issuecomment-1926477333
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also replace the filtering of `finalSettings` in line 10 with something like this to correctly remove the `null` values from the generated config file:

```nix
  finalSettings = let
    filter = lib.filterAttrsRecursive (_: v: v != null) cfg.settings;
  in
    filter //
    {
      listeners = builtins.map (l: lib.filterAttrsRecursive (_: v: v != null) l) filter.listeners;
    };
```
