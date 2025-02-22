From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse.tools: fix the eval
Date: Sat, 22 Feb 2025 16:19:27 +0000
Message-ID: <384282.c2676288708@nixpkgs.nixlore.dev>
In-Reply-To: <384282@nixpkgs.nixlore.dev>
References: <384282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384282#issuecomment-2676288708
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gah, `matrix-synapse-tools` is in `aliases.nix`, but it's not an alias:

```nix
  matrix-synapse-tools = recurseIntoAttrs {
    rust-synapse-state-compress = lib.warnOnInstantiate "`matrix-synapse-tools.rust-synapse-compress-state` has been renamed to `rust-synapse-compress-state`" rust-synapse-state-compress;
    synadm = lib.warnOnInstantiate "`matrix-synapse-tools.synadm` has been renamed to `synadm`" synadm;
  }; # Added 2025-02-20
```

I don't see an easy way to refer to it with aliases disabled.
