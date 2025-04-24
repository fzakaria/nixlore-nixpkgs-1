From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hunspell: refactor, to by-name and add withDicts helper
Date: Thu, 24 Apr 2025 16:06:53 +0000
Message-ID: <397817.rc2058794872@nixpkgs.nixlore.dev>
In-Reply-To: <397817.patch.d8220bdba88e@nixpkgs.nixlore.dev>
References: <397817@nixpkgs.nixlore.dev> <397817.patch.d8220bdba88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397817#discussion_r2058794872
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunspell/wrapper.nix b/pkgs/by-name/hu/hunspell/wrapper.nix
> @@ -1,33 +1,39 @@
> [...]
> -  searchPath = lib.makeSearchPath "share/hunspell" dicts;
> -in
> -stdenv.mkDerivation {
> -  inherit (lib.appendToName "with-dicts" hunspell) name;
>  
> -  nativeBuildInputs = [ makeBinaryWrapper ];
> +lib.makeOverridable (
> +  { ... }@hunspellDicts:

It took me a minute to figure out that this `hunspellDicts` is not the one coming from `callPackage`. It may be a good idea, to name it something else

```suggestion
lib.makeOverridable (
  { ... }@dicts:
```
