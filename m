From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: split out the Darwin build into a separate expression
Date: Tue, 11 Jun 2024 15:00:56 +0000
Message-ID: <319047.rc1635047010@nixpkgs.nixlore.dev>
In-Reply-To: <319047.patch.b0a82fe902ac@nixpkgs.nixlore.dev>
References: <319047@nixpkgs.nixlore.dev> <319047.patch.b0a82fe902ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319047#discussion_r1635047010
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -204,7 +173,7 @@ self = stdenv.mkDerivation {
>      "out" "dev" "drivers"
>    ] ++ lib.optionals enableOSMesa [
>      "osmesa"
> -  ] ++ lib.optionals stdenv.isLinux [
> +  ] ++ [
>      "driversdev"

I'd move this up to the unilateral section so it looks neater, even thought it causes a rebuild.
