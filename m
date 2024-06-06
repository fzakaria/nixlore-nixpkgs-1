From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: make deriv options overridable attributes
Date: Thu, 06 Jun 2024 22:10:52 +0000
Message-ID: <317746.c2153484532@nixpkgs.nixlore.dev>
In-Reply-To: <317746@nixpkgs.nixlore.dev>
References: <317746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317746#issuecomment-2153484532
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's only my taste :-)

We could make all assertions at the start (kind of like check-type/declare in lisp) - which feels more "organized" - assertions are separate from build logic. For example:

```
{

...

# Build options  
, threadSupport ? (stdenv.hostPlatform.isx86 || "aarch64-linux" == stdenv.hostPlatform.system || "aarch64-darwin" == stdenv.hostPlatform.system)
, linkableRuntime ? stdenv.hostPlatform.isx86
, disableImmobileSpace ? false
, purgeNixReferences ? false
, coreCompression ? true
, markRegionGC ? threadSupport
}:

assert coreCompression -> !purgeNixReferences;
assert markRegionGC -> threadSupport;

let ...
```

Similarly - build-time env variables inside mkDerivation  are separate from build options. These options can be used to decide on those flags/vars, but themselves are "metadata". Then it's more immediately visible, what is build-internal and what is "exported". (in passthru attrset).
