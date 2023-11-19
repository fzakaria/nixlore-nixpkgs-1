From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix build due to openblas update; 1483 -> 1538
Date: Sun, 19 Nov 2023 08:08:08 +0000
Message-ID: <268449.rc1398349220@nixpkgs.nixlore.dev>
In-Reply-To: <268449.rc1398348510@nixpkgs.nixlore.dev>
References: <268449@nixpkgs.nixlore.dev> <268449.rc1398348510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268449#discussion_r1398349220
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -37,15 +38,25 @@ let
> [...]
>    };
>  
> +  patches = [
> +    # openblas > v0.3.21 64-bit pkg-config file is now named openblas64.pc
> +    # can remove when patch is accepted upstream
> +    (fetchpatch {
> +      name = "openblas64-pkg-config.patch";
> +      url = "https://github.com/ggerganov/llama.cpp/pull/4134/commits/c885cc9f76c00557601b877136191b0f7aadc320.patch";

If not than:

```
# https://github.com/ggerganov/llama.cpp/pull/4134
url = "https://github.com/ggerganov/llama.cpp/commit/c885cc9f76c00557601b877136191b0f7aadc320.patch";
```

is the better choice.
