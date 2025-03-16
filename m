From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: add completions
Date: Sun, 16 Mar 2025 16:55:54 +0000
Message-ID: <374349.rc1997661459@nixpkgs.nixlore.dev>
In-Reply-To: <374349.rc1918971774@nixpkgs.nixlore.dev>
References: <374349@nixpkgs.nixlore.dev> <374349.rc1918971774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374349#discussion_r1997661459
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tilt/binary.nix b/pkgs/by-name/ti/tilt/binary.nix
> @@ -21,16 +23,30 @@ buildGoModule rec {
> [...]
>      homepage = "https://tilt.dev/";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ anton-dessiatov ];
>    };
> -}
> +}).overrideAttrs
> +  (old: {
> +    postInstall =

`postInstall` is a valid argument for buildGoModule, it will be forwarded to mkDerivation.
