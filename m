From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mesa: reword expression
Date: Sun, 03 Mar 2024 13:29:03 +0000
Message-ID: <286071.c1975163013@nixpkgs.nixlore.dev>
In-Reply-To: <286071@nixpkgs.nixlore.dev>
References: <286071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286071#issuecomment-1975163013
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two questions:

1. Does `lib.optional F C` generate a different code from `lib.optionals F [ C ]`?

2. Is this line expected?

```nix
++ lib.optional (vulkanLayers != []) "-D vulkan-layers=${builtins.concatStringsSep "," vulkanLayers}";
```

It has a whitespace between `-D` and the Meson flag. 

It will certainly be different from

```
 ++ lib.optional (vulkanLayers != []) (lib.mesonOption "vulkan-layers" (builtins.concatStringsSep "," vulkanLayers))
```
