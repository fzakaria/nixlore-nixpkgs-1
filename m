From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib.fetchers: add hash-normalization helpers
Date: Mon, 16 Sep 2024 09:28:13 +0000
Message-ID: <342072.c2352417802@nixpkgs.nixlore.dev>
In-Reply-To: <342072@nixpkgs.nixlore.dev>
References: <342072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342072#issuecomment-2352417802
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~eval error is due to `const` not being defined in `hAttrs`' definition:~~
```nix
let
  inherit (lib.attrsets) genAttrs intersectAttrs removeAttrs;
  inherit (lib.trivial) const functionArgs setFunctionArgs;

  hAttrs = genAttrs ([ "hash" ] ++ hashTypes) (const {});
  # ...
```

~~This is likely trivial... but I'm not yet awake-enough for it~~  :sweat_smile:

PS: Also, I can't reproduce this in the repl somehow?
```
nix-repl> let
            inherit (lib.attrsets) genAttrs;
            inherit (lib.trivial) const;
            hAttrs = genAttrs ([ "hash" ] ++ [ "sha256" ]) (const {});
          in hAttrs
{ hash = { ... }; sha256 = { ... }; }
```

PS: Nevermind, I ran `nixpkgs-review pr` so soon that it wasn't picking up the new commit, even though `git push` had already succeeded... so I guess GitHub does not provide read-after-write consistency  :grimacing:
