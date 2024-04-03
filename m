From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: improve "enable" descriptions
Date: Wed, 03 Apr 2024 23:09:31 +0000
Message-ID: <301325.rc1550632138@nixpkgs.nixlore.dev>
In-Reply-To: <301325.r1978275830@nixpkgs.nixlore.dev>
References: <301325@nixpkgs.nixlore.dev> <301325.r1978275830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301325#discussion_r1550632138
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -11,7 +11,7 @@ in
>    options.programs.regreet = {
>      enable = lib.mkEnableOption null // {
>        description = lib.mdDoc ''
> -        Enable ReGreet, a clean and customizable greeter for greetd.
> +        ReGreet, a clean and customizable greeter for greetd.

This is wrong.

The merge operator here completely overwrites the default description behavior of `lib.mkEnableOption`.

`programs.regreet.enable` renders as

> ReGreet, a clean and customizable greeter for greetd.
> 
> To use ReGreet, services.greetd has to be enabled and services.greetd.settings.default_session should contain the appropriate configuration to launch config.programs.regreet.package. For examples, see the [ReGreet Readme](https://github.com/rharish101/ReGreet#set-as-default-session).

with this change.
