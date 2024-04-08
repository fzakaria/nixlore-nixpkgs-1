From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/repart-image: supply explicit --architecture to repart
Date: Mon, 08 Apr 2024 12:44:31 +0000
Message-ID: <301581.rc1555775541@nixpkgs.nixlore.dev>
In-Reply-To: <301581.patch.b9fe4b1e26e5@nixpkgs.nixlore.dev>
References: <301581@nixpkgs.nixlore.dev> <301581.patch.b9fe4b1e26e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301581#discussion_r1555775541
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/image/repart-image.nix b/nixos/modules/image/repart-image.nix
> @@ -41,6 +41,25 @@
>  }:
>  
>  let
> +  systemdArch = let
> +    inherit (stdenvNoCC) hostPlatform;
> +  in
> +    if hostPlatform.isAarch32 then "arm"

Is this format documented anywhere? I'd expect this to have lived in `lib` already in some shape or form.
