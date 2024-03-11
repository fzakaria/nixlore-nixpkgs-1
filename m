From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] i3: fix and reenable the testsuite
Date: Mon, 11 Mar 2024 22:11:22 +0000
Message-ID: <294809.rc1520487444@nixpkgs.nixlore.dev>
In-Reply-To: <294809.patch.081b609aeaa1@nixpkgs.nixlore.dev>
References: <294809@nixpkgs.nixlore.dev> <294809.patch.081b609aeaa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294809#discussion_r1520487444
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
> @@ -29,27 +29,41 @@ stdenv.mkDerivation rec {
> [...]
> -  # Tests have been failing (at least for some people in some cases)
> -  # and have been disabled until someone wants to fix them. Some
> -  # initial digging uncovers that the tests call out to `git`, which
> -  # they shouldn't, and then even once that's fixed have some
> -  # perl-related errors later on. For more, see
> -  # https://github.com/NixOS/nixpkgs/issues/7957
> -  doCheck = false; # stdenv.hostPlatform.system == "x86_64-linux";
> +  doCheck = stdenv.hostPlatform.system == "x86_64-linux";

```suggestion
  doCheck = stdenv.hostPlatform.system == "x86_64-linux";
```
Can we try enabling this for supported platforms? ofborg should allow testing on aarch64, for instance.
