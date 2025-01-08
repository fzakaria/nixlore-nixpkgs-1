From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dashy-ui: The engine "node" is incompatible with this module.
Date: Wed, 08 Jan 2025 09:14:53 +0000
Message-ID: <370453.c2577168218@nixpkgs.nixlore.dev>
In-Reply-To: <370453@nixpkgs.nixlore.dev>
References: <370453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370453#issuecomment-2577168218
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar As it turns out, the primary issue came from `yarn` rather than the hooks themselves - [this](https://github.com/NixOS/nixpkgs/pull/371920/files#diff-275b744474ce14e4d8b8bf52c4207a41bd941e94171148167461bb8f59216c34R55-R57) is what actually fixed the problem. And as you guessed, it is indeed possible to override the derivation despite it being in `pkgs/build-support/`.
> 
> The only other question I can think of is whether or not the `yarn*Hooks` should be changed to make pinning a node version easier, or if this issue is niche enough that it isn't worth doing - this only happens when upstream doesn't update their node version stipulations often.

I think it is pretty niche, and the fact you can use `.override` and not `.overrideAttrs` makes this easy enough. Perhaps though, it would have been nice if the `yarn*Hooks` were part of the `yarn.passthru` attributes, and overriding `yarn`'s node would have overrided the hook's `node` package as well, so you could have used something like:

```nix
let
  yarn' = yarn.override { nodejs = nodejs-slim_20; };
in stdenv.mkDerivation(finalAttrs: {
  # ...
  nativeBuildInputs = [
    # ...
    yarn'.configHook
    nodejs-slim_20
    # ...
  ];
})
```
