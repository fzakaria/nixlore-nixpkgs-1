From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] slimserver: fix broken package
Date: Mon, 06 Nov 2023 14:32:35 +0000
Message-ID: <265556.rc1383433507@nixpkgs.nixlore.dev>
In-Reply-To: <265556.rc1383347865@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev> <265556.rc1383347865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556#discussion_r1383433507
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
> @@ -38,18 +58,26 @@ perlPackages.buildPerlPackage rec {
> [...]
>      homepage = "https://github.com/Logitech/slimserver";
>      description = "Server for Logitech Squeezebox players. This server is also called Logitech Media Server";
> -    # the firmware is not under a free license!
> +    # the firmware is not under a free license, but not included in the default package
>      # https://github.com/Logitech/slimserver/blob/public/8.3/License.txt
> -    license = licenses.unfree;
> +    license = if enableUnfreeFirmware then licenses.unfree else licenses.gpl2Only;
> +    mainProgram = "slimserver";

Yes I can do that, I just didn't touch the module in this change.
