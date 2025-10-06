From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Mon, 06 Oct 2025 19:55:59 +0000
Message-ID: <416436.rc2408245851@nixpkgs.nixlore.dev>
In-Reply-To: <416436.patch.383d3ffaf338@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.patch.383d3ffaf338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2408245851
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-core/package.nix b/pkgs/by-name/pl/plasticscm-client-core/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  extraLibs ? _: [ ],
> +  extraPkgs ? _: [ ],
> +  lib,
> +  libgcc,
> +  libz,
> +  plasticscm-client-core-unwrapped,
> +}:
> +buildFHSEnv {

Do you really need an FHS env for these packages or does [`autoPatchelfHook`](https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/autopatchelf.section.md) suffice?
