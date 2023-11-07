From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.fileset.maybeMissing`: init
Date: Tue, 07 Nov 2023 16:26:18 +0000
Message-ID: <265964.c1799113787@nixpkgs.nixlore.dev>
In-Reply-To: <265964@nixpkgs.nixlore.dev>
References: <265964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265964#issuecomment-1799113787
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The name suggests a parallel with `lib.optional : Bool -> a -> List a`, but there isn't one.
How about `unchecked` instead?

OT: I would quite like to have `fileset.optional : Bool -> FileSet -> FileSet` such that `optional false x == fileset.empty`. Example:

```nix
mkDerivation(finalAttrs: {
  src = fileset.unions [
    ./src
    (fileset.optional finalAttrs.doCheck ./tests)
  ];
})
```
