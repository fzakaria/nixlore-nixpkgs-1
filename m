From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: use patched editline
Date: Wed, 11 Sep 2024 03:01:58 +0000
Message-ID: <341131.rc1753046220@nixpkgs.nixlore.dev>
In-Reply-To: <341131.patch.10dff15f5a99@nixpkgs.nixlore.dev>
References: <341131@nixpkgs.nixlore.dev> <341131.patch.10dff15f5a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341131#discussion_r1753046220
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -79,6 +80,25 @@ assert lib.assertMsg (docCargoHash != null || docCargoLock != null)
> [...]
> +        url = "https://github.com/troglobit/editline/pull/70/commits/d0f2a5bc2300b96b2434c7838184c1dfd6a639f5.diff";
> +        hash = "sha256-0bbtYDUlk1wA0kpTtlaNI6KaCjLmAesZjcWBJZ+DpyQ=";
> +      })
> +
> +      (fetchpatch {
> +        url = "https://github.com/troglobit/editline/pull/70/commits/4c4455353a0a88bee09d5f27c28f81f747682fed.diff";
> +        hash = "sha256-nVezspwVzeB/8zENeKgwPVum0W1MLv4dOW0967WbX5w=";
> +      })

Could you vendor https://github.com/troglobit/editline/pull/70.patch in the repository instead? GitHub can garbage‐collect unmerged PR commits if they are later force‐pushed, which means that code review in upstreams can cause Nixpkgs builds to fail to reproduce in future.
