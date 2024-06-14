From: "croissong" <croissong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] updatecli: improve package quality
Date: Fri, 14 Jun 2024 09:08:20 +0000
Message-ID: <315979.rc1639521369@nixpkgs.nixlore.dev>
In-Reply-To: <315979.rc1639037790@nixpkgs.nixlore.dev>
References: <315979@nixpkgs.nixlore.dev> <315979.rc1639037790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315979#discussion_r1639521369
X-GitHub-Login: croissong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/updatecli/package.nix b/pkgs/by-name/up/updatecli/package.nix
> @@ -52,9 +61,10 @@ buildGoModule rec {
>        Updatecli is a command-line tool used to define and apply update strategies.
>      '';
>      homepage = "https://www.updatecli.io";
> -    changelog = "https://github.com/updatecli/updatecli/releases/tag/v${version}";
> +    changelog = "https://github.com/updatecli/updatecli/releases/tag/${src.rev}";
>      license = licenses.asl20;
>      mainProgram = "updatecli";
> +    platforms = platforms.linux;

Thank you both for the input! 
I wasn't aware that `buildGoModule` (and most build helpers for other languages as well) already provide sensible defaults for `platforms`.
For this package I agree that the defaults are fine, so I removed this change.
