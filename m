From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otb: fix build for unstable branch
Date: Tue, 18 Feb 2025 12:11:43 +0000
Message-ID: <383071.rc1959622415@nixpkgs.nixlore.dev>
In-Reply-To: <383071.patch.ed7f817ad0f3@nixpkgs.nixlore.dev>
References: <383071@nixpkgs.nixlore.dev> <383071.patch.ed7f817ad0f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383071#discussion_r1959622415
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -18,39 +23,191 @@
> [...]
> +        name = "fix-gcc13-build";
> +        url = "https://github.com/InsightSoftwareConsortium/ITK/commit/9a719a0d2f5f489eeb9351b0ef913c3693147a4f.patch";
> +        hash = "sha256-dDyqYOzo91afR8W7k2N64X6l7t6Ws1C9iuRkWHUe0fg=";
> +      })
> +    ];
> +
> +    cmakeFlags = oldArgs.cmakeFlags or [ ] ++ [
> +      "-DITK_USE_SYSTEM_EIGEN=ON"

```suggestion
      (lib.cmakeBool "ITK_USE_SYSTEM_EIGEN" true)
```
Can you consider using `lib.cmake{Bool,Feature}` please?
