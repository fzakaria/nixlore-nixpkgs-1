From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Superfluous use of `finalAttrs.{pname,version}` introducing overriding traps
Date: Wed, 29 May 2024 08:58:31 +0000
Message-ID: <310373.c2136901017@nixpkgs.nixlore.dev>
In-Reply-To: <310373@nixpkgs.nixlore.dev>
References: <310373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310373#issuecomment-2136901017
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be interested in some kind of function based src attribute.

Something like this:

```nix
stdenv.mkDerivation {
  pname = "foo";
  version = "1.2.3";

  srcHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="

  srcFor = { version, hash, ... }: fetchFromGitHub {
    owner = "foobar";
    repo = "foo";
    rev = "refs/tags/${version}";
    inherit hash;
  };
};
```

```nix
stdenv.mkDerivation {
  pname = "foo";
  version = "1.2.3";

  srcRev = "f853c074c86ce58df79fab3cfb80ae69133a31e1";
  srcHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="

  srcFor = { rev, hash, ... }: fetchFromGitHub {
    owner = "foobar";
    repo = "foo";
    inherit rev hash;
  };
};
```

Where `mkDerivation` will assign `src` like this:

```nix
  src = attrs.src or srcFor = {
    inherit (finalAttrs) version;
    inherit (stdenv) system;
    rev = finalAttrs.srcRev or null;
    hash = finalAttrs.srcHash;
  };
```

A bigger shortcoming of this would be that it only works for derivations that need a single source.
