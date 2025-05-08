From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applyPatches: passthru common src attributes
Date: Thu, 08 May 2025 05:14:50 +0000
Message-ID: <404702.c2861798821@nixpkgs.nixlore.dev>
In-Reply-To: <404702@nixpkgs.nixlore.dev>
References: <404702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404702#issuecomment-2861798821
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this actually puts stronger requirements on the `src` input than you might have realized. previously `src` could be anything coercible to a string: a `derivation`, a `path`, or even a path-like `string`. a couple use-cases which are no longer supported after this PR:

```nix
applyPatches {
  src = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/6814b2f572ca851a9142b2f2f34db0a14838ee49.tar.gz";
  };
  patches = [ ... ]; // or `postPatch = "true";` if you just want a repro.
}
```

```nix
applyPatches {
  src = ./src;
  patches = [ ... ];
}
```

```nix
applyPatches {
  name = "tmp";
  src = "/tmp";
  patches = [ ... ];
}
```

it feels right that `applyPatches` should support all the same `src` types as the underlying `mkDerivation`. though i do wonder which of these were ever even intended to be supported _by `mkDerivation`_ (probably not the last example 😉)
