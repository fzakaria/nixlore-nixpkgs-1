From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: init at 0.3.0-unstable-2024-10-13
Date: Sun, 13 Oct 2024 23:33:28 +0000
Message-ID: <340215.rc1798622566@nixpkgs.nixlore.dev>
In-Reply-To: <340215.patch.7a30e57ad207@nixpkgs.nixlore.dev>
References: <340215@nixpkgs.nixlore.dev> <340215.patch.7a30e57ad207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340215#discussion_r1798622566
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +  xxHash,
> +  zlib-ng,
> +  unstableGitUpdater,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "shadps4";
> +  version = "0.3.1-unstable-2024-10-13";

With fixed update script, it disagrees on the version:

```
+ update-source-version shadps4 0.3.0-unstable-2024-10-13 --rev=bd9f82df94847b4a5f3d2676ae938f064505c992
update-source-version: error: Failed to replace source revision 'bd9f82df94847b4a5f3d2676ae938f064505c992' to 'bd9f82df94847b4a5f3d2676ae938f064505c992' in 'shadps4'!
```

Base version should be the latest released version, so [0.3.0](https://github.com/shadps4-emu/shadPS4/releases/tag/v.0.3.0).

```suggestion
  version = "0.3.0-unstable-2024-10-13";
```
