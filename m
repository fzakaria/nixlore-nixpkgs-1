From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ut1999: add x86_64-darwin, aarch64-linux, i686-linux support, innoextract: enable on darwin
Date: Sun, 31 Mar 2024 05:42:28 +0000
Message-ID: <300203.rc1545550907@nixpkgs.nixlore.dev>
In-Reply-To: <300203.patch.9c9dc1f366ee@nixpkgs.nixlore.dev>
References: <300203@nixpkgs.nixlore.dev> <300203.patch.9c9dc1f366ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300203#discussion_r1545550907
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/ut1999/package.nix b/pkgs/by-name/ut/ut1999/package.nix
> @@ -47,34 +53,40 @@ in stdenv.mkDerivation rec {
> [...]
> -    runHook preInstall
> +  installPhase =
> +    let
> +      systemDir = {
> +        x86_64-linux = "System64";
> +        i686-linux = "System";
> +      }.${stdenv.hostPlatform.system} or (throw "unsupported system: ${stdenv.hostPlatform.system}");
> +    in ''

Here in the first commit, if I were you I'd unindent this in 1 level, so that the diff will be a bit smaller. i.e:

```suggestion
  installPhase = let
    systemDir = {
      x86_64-linux = "System64";
      i686-linux = "System";
    }.${stdenv.hostPlatform.system} or (throw "unsupported system: ${stdenv.hostPlatform.system}");
  in ''
```
