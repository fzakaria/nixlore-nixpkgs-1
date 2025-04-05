From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tiny-cuda-nn: mark as broken when !cudaSupport
Date: Sat, 05 Apr 2025 10:30:39 +0000
Message-ID: <395593.rc2029835018@nixpkgs.nixlore.dev>
In-Reply-To: <395593.patch.a6fff1179ee6@nixpkgs.nixlore.dev>
References: <395593@nixpkgs.nixlore.dev> <395593.patch.a6fff1179ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395593#discussion_r2029835018
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiny-cuda-nn/package.nix b/pkgs/by-name/ti/tiny-cuda-nn/package.nix
> @@ -177,6 +178,6 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with maintainers; [ connorbaker ];
>      platforms = platforms.linux;
>      # g++: error: unrecognized command-line option '-mf16c'
> -    broken = stdenv.hostPlatform.isAarch64;
> +    broken = stdenv.hostPlatform.isAarch64 || (!config.cudaSupport);

```suggestion
    badPlatforms = [
      # g++: error: unrecognized command-line option '-mf16c'
      lib.systems.inspect.patterns.isAarch64
    ];
    # <INSERT EXPLANATION>
    broken = !config.cudaSupport;
```
to make things clearer.
