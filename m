From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] osu-lazer{,-bin}: 2024.906.2 -> 2024.1009.1, refactor
Date: Wed, 09 Oct 2024 13:23:47 +0000
Message-ID: <347450.rc1793522757@nixpkgs.nixlore.dev>
In-Reply-To: <347450.patch.e72172778faf@nixpkgs.nixlore.dev>
References: <347450@nixpkgs.nixlore.dev> <347450.patch.e72172778faf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347450#discussion_r1793522757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +    extraPkgs = pkgs: with pkgs; [ icu ];
> +
> +    extraInstallCommands =
> +      let
> +        contents = appimageTools.extract { inherit pname version src; };
> +      in
> +      ''
> +        . ${makeWrapper}/nix-support/setup-hook

We can't use nativeBuildInputs here?
