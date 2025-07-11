From: "PhiliPdB" <PhiliPdB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpy: 0.8.0 -> 0.12.2
Date: Fri, 11 Jul 2025 18:49:25 +0000
Message-ID: <377607.rc2201537723@nixpkgs.nixlore.dev>
In-Reply-To: <377607.patch.d1daa51173cb@nixpkgs.nixlore.dev>
References: <377607@nixpkgs.nixlore.dev> <377607.patch.d1daa51173cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377607#discussion_r2201537723
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/jumpy/package.nix b/pkgs/by-name/ju/jumpy/package.nix
> @@ -14,19 +15,26 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-g/CpSycTCM1i6O7Mir+3huabvr4EXghDApquEUNny8c=";
>    };
>  
> +  cargoPatches = [
> +    (fetchpatch2 {
> +      url = "https://github.com/fishfolk/jumpy/pull/1051.patch?full_index=1";
> +      hash = "sha256-IWjBw1Wj/6CT/x6xm6vfpUMfk7A5/EsdbPDvWywRFc8=";

I think it is preferred to use the upstream commit, although I'm not sure about it.
This seemed to work fine for me (and yes that is the same hash).

```suggestion
      url = "https://github.com/fishfolk/jumpy/commit/8234e6d2c0b33c75e2112596ded1734fdba50fb8.patch?full_index=1";
      hash = "sha256-IWjBw1Wj/6CT/x6xm6vfpUMfk7A5/EsdbPDvWywRFc8=";
```
