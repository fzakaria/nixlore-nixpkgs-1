From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrpp: 1.0.4 -> 1.1.0-unstable-2024-01-22
Date: Wed, 24 Jan 2024 15:13:05 +0000
Message-ID: <282448.rc1465067289@nixpkgs.nixlore.dev>
In-Reply-To: <282448.rc1464924419@nixpkgs.nixlore.dev>
References: <282448@nixpkgs.nixlore.dev> <282448.rc1464924419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282448#discussion_r1465067289
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24914,9 +24914,9 @@ with pkgs;
>  
>    sdrplay = callPackage ../applications/radio/sdrplay { };
>  
> -  sdrpp = pin-to-gcc12-if-gcc13 (callPackage ../applications/radio/sdrpp {
> +  sdrpp = callPackage ../applications/radio/sdrpp {
>      inherit (darwin.apple_sdk.frameworks) AppKit;
> -  });
> +  };

I think moving that configuration there is probably better done in a separate change.
