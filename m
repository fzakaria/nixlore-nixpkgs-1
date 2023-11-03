From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Enable networkd by default
Date: Fri, 03 Nov 2023 08:55:44 +0000
Message-ID: <264967.rc1381319070@nixpkgs.nixlore.dev>
In-Reply-To: <264967.patch.d81e81603e50@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev> <264967.patch.d81e81603e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967#discussion_r1381319070
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
> @@ -924,6 +924,8 @@ in
>        description = "NSD authoritative only domain name service";
>  
>        after = [ "network.target" ];
> +      # Ensure that knot can bind port 53 before systemd-resolved's stub resolver attempts to.


```suggestion
      # Ensure that nsd can bind port 53 before systemd-resolved's stub resolver attempts to.
```
