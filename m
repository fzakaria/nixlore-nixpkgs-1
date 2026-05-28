From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: remove usage of pname from all ruby projects, fix typo in coltrane, migrate html-proofer to by-name
Date: Thu, 28 May 2026 21:41:11 +0000
Message-ID: <413258.r4385002307@nixpkgs.nixlore.dev>
In-Reply-To: <413258@nixpkgs.nixlore.dev>
References: <413258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413258#pullrequestreview-4385002307
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like removing these uses of `rec` but I hope that could be done without adding duplication. Can `bundlerApp` take a finalAttrs function like mkDerivation does, like this?

```nix
bundlerApp (final: {
  pname = "fusuma";
  exes = [ final.pname ];
  # ...
})
```

If it doesn't, how about a let expression?

```nix
let
  pname = "fusuma";
in bundlerApp {
  inherit pname;
  exes = [ pname ];
  # ...
})
```
