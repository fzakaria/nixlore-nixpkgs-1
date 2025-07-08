From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.ruamel-yaml: some improvements
Date: Tue, 08 Jul 2025 11:11:54 +0000
Message-ID: <421313.rc2192200996@nixpkgs.nixlore.dev>
In-Reply-To: <421313@nixpkgs.nixlore.dev>
References: <421313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421313#discussion_r2192200996
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchhg/default.nix b/pkgs/build-support/fetchhg/default.nix
> @@ -3,39 +3,71 @@
> [...]
> -else
> -  # TODO: statically check if mercurial as the https support if the url starts with https.
> -  stdenvNoCC.mkDerivation {
> -    name = "hg-archive" + (lib.optionalString (name != null) "-${name}");
> -    builder = ./builder.sh;
> -    nativeBuildInputs = [ mercurial ];
> +lib.extendMkDerivation {
> +  constructDrv = stdenvNoCC.mkDerivation;

> Both comments have been addressed, the second one by borrowing code from fetchurl.

It seems like you choose to observe the overridden `outputHash`. How about excluding `hash` from passing to `stdenv.mkDerivation`?

```suggestion
  constructDrv = stdenvNoCC.mkDerivation;
  excludeDrvArgNames = [
    "hash"
    "sha256"
  ];
```
