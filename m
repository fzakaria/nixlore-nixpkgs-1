From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Mon, 13 Jan 2025 07:25:46 +0000
Message-ID: <373201.rc1912762174@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1912494289@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1912494289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1912762174
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -157,6 +157,30 @@ in
>        '';
>      };
>  
> +    source = lib.mkOption {
> +      type = lib.types.str;

Uhm, to be equivalent to `<nixpkgs>` it should also allow local paths. For example, using a local checkout of Nixpkgs with some patch could be useful. Also `builtins.fetchTarball` does not return a derivation, so that type may be confusing.
