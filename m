From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add withSsh flag and defaultEditor parameter
Date: Wed, 26 Jun 2024 08:42:59 +0000
Message-ID: <322600.rc1654392303@nixpkgs.nixlore.dev>
In-Reply-To: <322600.patch.9685532ff583@nixpkgs.nixlore.dev>
References: <322600@nixpkgs.nixlore.dev> <322600.patch.9685532ff583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322600#discussion_r1654392303
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
> @@ -13,8 +13,16 @@
> [...]
> +, withSsh ? false, openssh
> +# Default editor to use when neither VISUAL or EDITOR are defined
> +, withDefaultEditor ? false, nvi
> +, defaultEditor ? null
>  }:
>  
> +let
> +  defaultEditor' = if (defaultEditor != null) then defaultEditor else nvi;

* Is there a way to assert that `defaultEditor'` provides `meta.mainProgram`, so that `lib.getExe` used below will work properly?
* If `defaultEditor` is set then `withDefaultEditor` should be `true`, no?
