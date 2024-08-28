From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.mosquitto: remove `with lib;`
Date: Wed, 28 Aug 2024 20:48:02 +0000
Message-ID: <338022.rc1735273011@nixpkgs.nixlore.dev>
In-Reply-To: <338022.patch.481df957a679@nixpkgs.nixlore.dev>
References: <338022@nixpkgs.nixlore.dev> <338022.patch.481df957a679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338022#discussion_r1735273011
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -1,47 +1,44 @@
> [...]
>  let
>    cfg = config.services.mosquitto;
>  
>    # note that mosquitto config parsing is very simplistic as of may 2021.
>    # often times they'll e.g. strtok() a line, check the first two tokens, and ignore the rest.
> -  # there's no escaping available either, so we have to prevent any being necessary.
> -  str = types.strMatching "[^\r\n]*" // {
> +  # there's no escaping available either, so we have to prevent lib.any being necessary.

extra substitution here
