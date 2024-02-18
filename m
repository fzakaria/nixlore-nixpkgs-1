From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "openobserve: 0.7.2 -> 0.8.1"
Date: Sun, 18 Feb 2024 14:10:16 +0000
Message-ID: <289751.rc1493774868@nixpkgs.nixlore.dev>
In-Reply-To: <289751.patch.f90974b6576f@nixpkgs.nixlore.dev>
References: <289751@nixpkgs.nixlore.dev> <289751.patch.f90974b6576f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289751#discussion_r1493774868
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11467,6 +11467,10 @@ with pkgs;
>  
>    openfortivpn = callPackage ../tools/networking/openfortivpn { };
>  
> +  openobserve = darwin.apple_sdk_11_0.callPackage ../servers/monitoring/openobserve {
> +    apple_sdk = darwin.apple_sdk_11_0;
> +  };

Does this work?

```suggestion
  openobserve = callPackage ../servers/monitoring/openobserve {
    stdenv = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;
  };
```
