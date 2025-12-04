From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Thu, 04 Dec 2025 15:34:14 +0000
Message-ID: <398667.rc2589556222@nixpkgs.nixlore.dev>
In-Reply-To: <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.patch.aee6662b429c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2589556222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headplane/package.nix b/pkgs/by-name/he/headplane/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      goRoot="$(go env GOROOT)"
> +
> +      wasm_exec="$goRoot/misc/wasm/wasm_exec.js"
> +      if [ ! -e "$wasm_exec" ]; then
> +        wasm_exec="$(find "$goRoot" -path '*wasm_exec.js' -print -quit || true)"
> +      fi
> +
> +      if [ -z "$wasm_exec" ] || [ ! -e "$wasm_exec" ]; then

```suggestion
      if [[ -z "$wasm_exec" || ! -e "$wasm_exec" ]]; then
```
nix stdenv always uses bash and we don't need to hinder ourselves with posix sh.
