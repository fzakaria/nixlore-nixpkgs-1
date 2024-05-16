From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.screen's assertion doesn't run, possibly due to confusing semantics around mkIf?
Date: Thu, 16 May 2024 13:24:30 +0000
Message-ID: <312194.c2115239401@nixpkgs.nixlore.dev>
In-Reply-To: <312194@nixpkgs.nixlore.dev>
References: <312194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312194#issuecomment-2115239401
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's presumably a way to do this in https://github.com/NixOS/nixpkgs/blob/master/lib/modules.nix that does the right thing.

I found a way, but it's gross.

Disclaimer: I've never explored the innards of options/module merging, so my understanding/terminology is going to be way off.

The idea is to lift the plain attrset into the NixOS module value space (?) via `lib.mkIf true`, and then use `lib.mkMerge` as an alternative to `//`.

```nix
config = lib.mkMerge [
  (lib.mkIf true { assertions = foo; })
  (lib.mkIf cfg.enable { blah = 2; })
];
```

It works!
