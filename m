From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xkb: extract from xserver
Date: Sun, 21 Jul 2024 17:23:54 +0000
Message-ID: <308475.rc1685781503@nixpkgs.nixlore.dev>
In-Reply-To: <308475.patch.8325c515a5b3@nixpkgs.nixlore.dev>
References: <308475@nixpkgs.nixlore.dev> <308475.patch.8325c515a5b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308475#discussion_r1685781503
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -679,7 +679,7 @@ in
>  
>      services.xserver.displayManager.xserverArgs =
>        [ "-config ${configFile}"
> -        "-xkbdir" "${config.services.xkb.dir}"
> +        "-xkbdir" config.services.xkb.dir

Won’t this change semantics if path expression is supplied to the option?
