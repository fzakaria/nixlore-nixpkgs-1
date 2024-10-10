From: "peterldowns" <peterldowns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-search-cli: unstable-2023-09-12 -> v0.2.0+commit.7d6b4c5
Date: Thu, 10 Oct 2024 19:30:33 +0000
Message-ID: <347778.rc1795980950@nixpkgs.nixlore.dev>
In-Reply-To: <347778.patch.f594aa0398ef@nixpkgs.nixlore.dev>
References: <347778@nixpkgs.nixlore.dev> <347778.patch.f594aa0398ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347778#discussion_r1795980950
X-GitHub-Login: peterldowns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-search-cli/package.nix b/pkgs/by-name/ni/nix-search-cli/package.nix
> @@ -1,33 +1,46 @@
> [...]
> +let
> +  # latest release version, without "v" prefix and "+commit" build metadata
> +  # semver information:
> +  # https://github.com/peterldowns/nix-search-cli/releases/tag/v0.2%2Bcommit.7d6b4c5
> +  version = "0.2.0";
> +  commit = "7d6b4c5";
> +  srcHash = "sha256-0Zms/QVCUKxILLLJYsaodSW64DJrVr/yB13SnNL8+Wg=";
> +  vendorHash = "sha256-RZuB0aRiMSccPhX30cGKBBEMCSvmC6r53dWaqDYbmyA=";

to come up with these, i replaced them with `lib.fakeHash` and then ran
```
NIX_PATH=nixpkgs=/Users/pd/code/nixpkgs nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
```
from inside the `pkgs/by-name/ni/nix-search-cli/` directory. Each time the build failed with a mismatched hash error, I replaced the `lib.fakeHash` with whatever hash it expected.
