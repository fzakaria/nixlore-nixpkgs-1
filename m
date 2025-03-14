From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] expressvpn: fix daemon not able to modify resolv.conf
Date: Fri, 14 Mar 2025 18:13:24 +0000
Message-ID: <379943.rc1996051615@nixpkgs.nixlore.dev>
In-Reply-To: <379943.rc1994382737@nixpkgs.nixlore.dev>
References: <379943@nixpkgs.nixlore.dev> <379943.rc1994382737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379943#discussion_r1996051615
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expressvpn/package.nix b/pkgs/by-name/ex/expressvpn/package.nix
> @@ -49,12 +49,21 @@ let
>    };
>  
>    expressvpndFHS = buildFHSEnv {
> -    inherit pname version;
> +    inherit version;
> +    pname = "expressvpnd";
>  
>      # When connected, it directly creates/deletes resolv.conf to change the DNS entries.

I don't understand.
After doing `mount --bind A B`, executing `cp A B` will fail with "A and B are the same file".

Unless the FHS env is messing with the bind mount I don't see how the copy could work.
