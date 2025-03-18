From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] expressvpn: fix daemon not able to modify resolv.conf
Date: Tue, 18 Mar 2025 08:23:13 +0000
Message-ID: <379943.rc2000453404@nixpkgs.nixlore.dev>
In-Reply-To: <379943.rc1994382737@nixpkgs.nixlore.dev>
References: <379943@nixpkgs.nixlore.dev> <379943.rc1994382737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379943#discussion_r2000453404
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

Oh, I see. Thanks for taking the time to make a video :+1: 

So the crucial point is that expressvpnd *replaces* resolv.conf (modifying in place would go through the bind mount).

But if I understand the changes and the video correctly, we could remove the copy *before* the loop, right? Since it will always throw an error?
