From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs-transfer: 0.1.0-unstable-2024-10-07 -> 0.1.0-unstable-2025-05-05
Date: Wed, 14 May 2025 02:59:18 +0000
Message-ID: <406035.rc2087939995@nixpkgs.nixlore.dev>
In-Reply-To: <406035.rc2086911658@nixpkgs.nixlore.dev>
References: <406035@nixpkgs.nixlore.dev> <406035.rc2086911658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406035#discussion_r2087939995
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-lfs-transfer/package.nix b/pkgs/by-name/gi/git-lfs-transfer/package.nix
> @@ -1,20 +1,25 @@
> [...]
> -    hash = "sha256-YsplPW3i4W1RfkWQI1eGXFXb3JofQwKe+9LbjxeL1cM=";
> +    rev = "0d51139d5979491e819ba4751235e2ab4b763c6e";
> +    hash = "sha256-cufY0CdkTIVHFH3LesAxMDV4KNIqjxFO2m3dLoBNM9U=";
>    };
> +  postPatch = ''
> +    substituteInPlace go.mod \
> +      --replace-fail "go 1.21" "go ${go.version}"
> +  '';

You are right, `postPatch` is not needed to build this package.
When preparing this commit, I set `vendorHash` to b.fakeHash` to get the correct `vendorHash`. The build system asked me to run `go mod tidy` and did not give me the right hash. Only with this `postPatch`, I could get the correct `vendorHash`. But after that, it is no longer needed.
