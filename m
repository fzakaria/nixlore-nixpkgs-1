From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Wed, 23 Jul 2025 12:30:10 +0000
Message-ID: <420575.rc2225432416@nixpkgs.nixlore.dev>
In-Reply-To: <420575.rc2205823493@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.rc2205823493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2225432416
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -714,6 +716,15 @@ let
> [...]
> +      preserveMetaFields ? [
> +        "name"
> +        "pname"
> +        "version"
> +        "license"
> +        "vendor"
> +        "cpe"
> +        "mainProgram"

e.g. something like this (took the code from the `pkg-config` hook and adjusted.)

The trick is that the `addToMetaPath` hook gets called for all (propagated) inputs of the derivation. So it shows all our build time dependencies.
```bash
# Skip setup hook if we're neither a build-time dep, nor, temporarily, doing a
# native compile.
#
# TODO(@Ericson2314): No native exception
[[ -z ${strictDeps-} ]] || (( "$hostOffset" < 0 )) || return 0

addToMetaPath() {
    # See ../setup-hooks/role.bash
    local role_post
    getHostRoleEnvHook

    addToSearchPath "META_DEPENDENCIES${role_post}" "$1/nix-support/meta.json"
}

# See ../setup-hooks/role.bash
getTargetRole
getTargetRoleWrapper

addEnvHooks "$targetOffset" addToMetaPath

# No local scope in sourced file
unset -v role_post


writeMetaJson() {
  mkdir -p "$output/nix-support"

  # TODO: idk what the role_post stuff is needed here because not familiar with cross compile
  IFS=':' read -ra dependencies <<< "$META_DEPENDENCIES"

  # add a dependencies key containing the recursive meta json contents of all dependencies
  # code currently assumes `meta.json` always exists
  { echo "$nixMetaJSON" ; jq '{dependencies:.}' --slurp "${dependencies[@]}" } | jq --slurp . > "$output/nix-support/meta.json"


}

fixupOutputHooks+=(writeMetaJson)
```
