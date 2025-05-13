From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs-transfer: 0.1.0-unstable-2024-10-07 -> 0.1.0-unstable-2025-05-05
Date: Tue, 13 May 2025 14:02:11 +0000
Message-ID: <406035.rc2086911658@nixpkgs.nixlore.dev>
In-Reply-To: <406035.patch.e2d046f676ce@nixpkgs.nixlore.dev>
References: <406035@nixpkgs.nixlore.dev> <406035.patch.e2d046f676ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406035#discussion_r2086911658
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
Why do you change that? it will work without it
