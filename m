From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closureInfo: handle empty path set explicitly
Date: Sat, 04 Nov 2023 16:18:11 +0000
Message-ID: <265414.rc1382424692@nixpkgs.nixlore.dev>
In-Reply-To: <265414.rc1382382726@nixpkgs.nixlore.dev>
References: <265414@nixpkgs.nixlore.dev> <265414.rc1382382726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265414#discussion_r1382424692
X-GitHub-Login: lheckemann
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

I don't like this and we should ignore that particular behaviour imho. :D
