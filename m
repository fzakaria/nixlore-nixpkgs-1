From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closureInfo: handle empty path set explicitly
Date: Sat, 04 Nov 2023 12:24:39 +0000
Message-ID: <265414.rc1382382726@nixpkgs.nixlore.dev>
In-Reply-To: <265414.patch.bdd23d10b258@nixpkgs.nixlore.dev>
References: <265414@nixpkgs.nixlore.dev> <265414.patch.bdd23d10b258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265414#discussion_r1382382726
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/closure-info.nix b/pkgs/build-support/closure-info.nix
> @@ -21,14 +21,22 @@ stdenv.mkDerivation {
> [...]
> 
>        mkdir $out
> 
> -      jq -r ".closure | map(.narSize) | add" < "$NIX_ATTRS_JSON_FILE" > $out/total-nar-size
> -      jq -r '.closure | map([.path, .narHash, .narSize, "", (.references | length)] + .references) | add | map("\(.)\n") | add' < "$NIX_ATTRS_JSON_FILE" | head -n -1 > $out/registration
> -      jq -r '.closure[].path' < "$NIX_ATTRS_JSON_FILE" > $out/store-paths
> +      if [[ -n "$empty" ]]; then
> +        echo 0 > $out/total-nar-size

To be consistent with the version from before this should actually be `echo null` I'm afraid:

```
$  nix --version                                                                       
nix (Nix) 2.17.1
$ git describe       
23.11-pre-56676-gf126ff2c29d7
$ cat $(nix-build -E 'with import ./. {}; closureInfo { rootPaths = []; }')/total-nar-size
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/y6d6xdymhrcq400ydfql65ka6hxay7d5-closure-info
copying path '/nix/store/y6d6xdymhrcq400ydfql65ka6hxay7d5-closure-info' from 'https://cache.nixos.org'...
null
```
