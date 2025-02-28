From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xrsh: init at 0.143
Date: Fri, 28 Feb 2025 10:59:25 +0000
Message-ID: <375328.rc1975221093@nixpkgs.nixlore.dev>
In-Reply-To: <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
References: <375328@nixpkgs.nixlore.dev> <375328.patch.75507ec6f8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375328#discussion_r1975221093
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrsh/package.nix b/pkgs/by-name/xr/xrsh/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  writeShellApplication,
> +  python3Packages,
> +  lib,
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "xrsh";
> +  version = "0.143";

Since the project has no stable tags and is updated directly from a commit, I think a more suitable naming would be (as per [the documentation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)):

```suggestion
  version = "0.143-unstable-2025-02-21";
```

This change should also be done in the commit and PR titles as well:

```
xrsh: init at 0.143-unstable-2025-02-21
```
