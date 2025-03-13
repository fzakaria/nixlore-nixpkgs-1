From: "e2r2fx" <e2r2fx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] expressvpn: fix daemon not able to modify resolv.conf
Date: Thu, 13 Mar 2025 14:52:04 +0000
Message-ID: <379943.rc1993703713@nixpkgs.nixlore.dev>
In-Reply-To: <379943.rc1990225477@nixpkgs.nixlore.dev>
References: <379943@nixpkgs.nixlore.dev> <379943.rc1990225477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379943#discussion_r1993703713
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
> +    # Setting the name makes the wrapper executable available as $out/bin/expressvpnd

Is exactly as my comment says, for the executable to be available as $out/bin/expressvpnd when its used in the main derivation we need to pass the name.
