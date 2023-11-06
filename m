From: "jecaro" <jecaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] slimserver: fix broken package
Date: Mon, 06 Nov 2023 13:40:44 +0000
Message-ID: <265556.rc1383347865@nixpkgs.nixlore.dev>
In-Reply-To: <265556.patch.ecbaf12b43f3@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev> <265556.patch.ecbaf12b43f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556#discussion_r1383347865
X-GitHub-Login: jecaro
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

If `slimserver` is the main program of the package, I would expect the systemd service to call `slimserver` but it still calls `slimserver.pl`. 
Shouldn't we change the service file as well to reflect this change?
