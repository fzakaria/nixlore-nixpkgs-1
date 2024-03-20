From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Wed, 20 Mar 2024 02:30:42 +0000
Message-ID: <293498.r1947835383@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#pullrequestreview-1947835383
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sourceRoot` corresponds to the shell variable/environment variable `$sourceRoot` inside the build script. It might be surprising if `sourceRoot` gets implicitly prefixed.

Developers who set `sourceRoot` is responsible to make sure it goes right, and we just need to document how it should be set. The documentation can be placed under the [*Languages and Frameworks*](https://nixos.org/manual/nixpkgs/unstable/#chap-language-support) chapter of *Nixpkgs Manual*.

Such input argument is also an example of "arguments that cannot be passed to `stdenv.mkDeriaviton`". Such arguments are not only the main obstacle of adding fixed-point arguments support, but also the motivation behind custom overriders like `overridePythonAttrs`, `overrideLispAttrs` and `overrideNimAttrs`, despite all the issues they have.

If it is necessary to specify the sub-path through an attribute, I hope it could be something like `subSourceRoot`. If so, we could specify
```nix
  inherit subSourceRoot; # Simpler version of subSourceRoot  = args.subSourceRoot or "."
  sourceRoot = finalAttrs.pname
    + lib.optionalString (finalAttrs.subSourceRoot != ".") "/${finalAttrs.subSourceRoot}";
```
