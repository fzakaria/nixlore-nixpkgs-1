From: "e2r2fx" <e2r2fx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] expressvpn: fix daemon not able to modify resolv.conf
Date: Tue, 18 Mar 2025 13:27:36 +0000
Message-ID: <379943.rc2001049414@nixpkgs.nixlore.dev>
In-Reply-To: <379943.rc1994382737@nixpkgs.nixlore.dev>
References: <379943@nixpkgs.nixlore.dev> <379943.rc1994382737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379943#discussion_r2001049414
X-GitHub-Login: e2r2fx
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

Yup that part is actually unnecessary now good catch
