From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: fix timeline options type
Date: Tue, 02 Jul 2024 16:15:38 +0000
Message-ID: <324083.rc1662816459@nixpkgs.nixlore.dev>
In-Reply-To: <324083.rc1662806311@nixpkgs.nixlore.dev>
References: <324083@nixpkgs.nixlore.dev> <324083.rc1662806311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324083#discussion_r1662816459
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -23,6 +23,8 @@ let
>        "yes"
>      else if v == false then
>        "no"
> +    else if isInt v then
> +      "\"${v}\""

I'm referring to the code you added in this PR - `toString v` is the same as `toJSON v`, for some int `v`
