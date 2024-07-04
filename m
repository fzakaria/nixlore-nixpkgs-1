From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatic `finalAttrs` pattern migration
Date: Thu, 04 Jul 2024 17:25:06 +0000
Message-ID: <293452.c2209379803@nixpkgs.nixlore.dev>
In-Reply-To: <293452@nixpkgs.nixlore.dev>
References: <293452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293452#issuecomment-2209379803
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxalica no, `oldAttrs` in that example is `prevAttrs`, not `finalAttrs`. Here's a full example that should hopefully demonstrate, why this works:
```nix
# hello_2_10/package.nix
{ stdenv, fetchurl }:

stdenv.mkDerivation (finalAttrs: {
  pname = "hello";
  version = "2.10";

  src = fetchurl {
    url = "mirror://gnu/hello/hello-${finalAttrs.version}.tar.gz";
    hash = "sha256-MeBmE3qWJnbon2nRtlOC3pWn732RS4y5VvQepy4PUWs=";
  };
})
```
```nix
# some_overlay.nix
hello_2_12 = hello_2_10.overrideAttrs (
  finalAttrs: prevAttrs: {
    version = "2.12";
    src = prevAttrs.src.overrideAttrs {
      outputHash = "sha256-zwSvhtwIUmjF9EcPuuSbGK+8Iht4CWqrhC2TSna60Ks=";
    };
  }
);
```

The reason, why you don't have to manually propagate `version` to `src` is because the original derivation used `finalAttrs.version` when specifying the `url` in `fetchurl` (or something like `rev = "v${finalAttrs.version}"` in the case of `fetchFromGithub`).

Edit: sniped, lol
