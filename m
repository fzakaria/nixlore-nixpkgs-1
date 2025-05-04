From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orogene: fix build
Date: Sun, 04 May 2025 05:00:28 +0000
Message-ID: <403924.rc2072520956@nixpkgs.nixlore.dev>
In-Reply-To: <403924.rc2072506252@nixpkgs.nixlore.dev>
References: <403924@nixpkgs.nixlore.dev> <403924.rc2072506252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403924#discussion_r2072520956
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orogene/package.nix b/pkgs/by-name/or/orogene/package.nix
> @@ -20,8 +22,17 @@ rustPlatform.buildRustPackage rec {
>      fetchSubmodules = true;
>    };
>  
> +  cargoPatches = [
> +    # Workaround to avoid "error[E0282]"
> +    # ref: https://github.com/orogene/orogene/pull/315
> +    (fetchpatch {

I wasn't aware that we need to vendor unmerged patches to refer to them. :bow: 

Updated in https://github.com/NixOS/nixpkgs/compare/ca4e9a502911559f61b300c33323e985583b6c5d..81e46d3620a9a03b48116960f9f2584be9630d72

The patch has been generated with

```bash
curl --silent https://github.com/orogene/orogene/commit/2f774bb5b1067fb0f5f827140aff328190af0452.patch |
 sed --quiet '/^diff --git /,$p' > pkgs/by-name/or/orogene/update-outdated-lockfile.patch
```
