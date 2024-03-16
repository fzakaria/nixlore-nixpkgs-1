From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Sat, 16 Mar 2024 16:27:46 +0000
Message-ID: <296009.rc1527197305@nixpkgs.nixlore.dev>
In-Reply-To: <296009.rc1527162275@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev> <296009.rc1527162275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#discussion_r1527197305
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -44,8 +44,8 @@ in {
>        '';
>        apply = steam: steam.override (prev: {
>          extraEnv = (lib.optionalAttrs (cfg.extraCompatPackages != [ ]) {
> -            STEAM_EXTRA_COMPAT_TOOLS_PATHS = makeBinPath cfg.extraCompatPackages;
> -          }) // (prev.extraEnv or {});
> +          STEAM_EXTRA_COMPAT_TOOLS_PATHS = makeSearchPathOutput "steamcompattool" "" cfg.extraCompatPackages;

Yup; an output that only concerns the compat tool files. It wouldn't really be "additional" in most cases though as most compat tools one and only purpose is to act as a compat tool and would therefore have an empty `out` just like what I did to proton-ge-bin.
