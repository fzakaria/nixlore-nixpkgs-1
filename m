From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: allow customizing Cargo features
Date: Wed, 09 Dec 2026 22:23:15 +0000
Message-ID: <598625.rc4864561052@nixpkgs.nixlore.dev>
In-Reply-To: <598625.patch.ba8304ee228a@nixpkgs.nixlore.dev>
References: <598625@nixpkgs.nixlore.dev> <598625.patch.ba8304ee228a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598625#discussion_r4864561052
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209222315.IiYuOtxccf47HemvuDmXlre3Yk5J6Vmrqrd3qM3BHyk@z>

> diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
> @@ -24,8 +24,20 @@
> [...]
>  
> +assert lib.assertMsg (
> +  withDefaultFeatures -> (withKafka && withJemalloc)
> +) "vector: withKafka and withJemalloc cannot be disabled when withDefaultFeatures is true";
> +
> +let
> +  inherit (stdenv.hostPlatform) isLinux isDarwin;
> +in

```suggestion
let
  inherit (stdenv.hostPlatform) isLinux isDarwin;

  withKafka =
    withDefaultFeatures || lib.elem "sinks-kafka" features || lib.elem "sources-kafka" features;
  withJemalloc = withDefaultFeatures || lib.elem "tikv-jemallocator" features;
in
```

What about something like this instead, along with removing the withKafka and withJemalloc from the arguments?
