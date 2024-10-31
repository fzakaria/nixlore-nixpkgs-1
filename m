From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaylock-plugin: init at unstable-2025-01-28
Date: Thu, 31 Oct 2024 06:24:45 +0000
Message-ID: <352330.rc1823820917@nixpkgs.nixlore.dev>
In-Reply-To: <352330.rc1822559330@nixpkgs.nixlore.dev>
References: <352330@nixpkgs.nixlore.dev> <352330.rc1822559330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352330#discussion_r1823820917
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mstoeckl";
> +    repo = "swaylock-plugin";
> +    rev = "v${version}";
> +    hash = "sha256-Kd6Gqs+YnQu3qKfEeqW5CG38bU2gH2hqjoFEojWa8a4=";
> +  };
> +in
> +stdenv.mkDerivation {

In case any bystander is reading this, @r-vdp gave me an example in which the early let binding is breaking things:

```
nix-repl> ((stdenv.mkDerivation (finalAttrs: { pname = "foo"; version = 1; src = fetchurl { url = "https://foo.org/${toString finalAttrs.version}"; }; })).overrideAttrs { version = 2; }).src.url
"https://foo.org/2"

nix-repl> ((let version = 1; in stdenv.mkDerivation { pname = "foo"; inherit version; src = fetchurl { url = "https://foo.org/${toString version}"; }; }).overrideAttrs { version = 2; }).src.url
"https://foo.org/1"
```

So overall, the derivation computation usually works, even with the early let binding. However, probing the derivation attributes **before** the full derivation evaluation breaks.
