From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "openobserve: 0.7.2 -> 0.8.1"
Date: Mon, 19 Feb 2024 00:21:49 +0000
Message-ID: <289751.rc1493885268@nixpkgs.nixlore.dev>
In-Reply-To: <289751.rc1493774868@nixpkgs.nixlore.dev>
References: <289751@nixpkgs.nixlore.dev> <289751.rc1493774868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289751#discussion_r1493885268
X-GitHub-Login: infinisil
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

Not entirely. It looks like there's also a separate `rustPlatform` attribute provided by the `darwin.apple_sdk_11_0.callPackage`.
