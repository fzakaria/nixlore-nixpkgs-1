From: "manipuladordedados" <manipuladordedados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emilua: refactor
Date: Sat, 27 Jan 2024 16:03:24 +0000
Message-ID: <283805.rc1468514706@nixpkgs.nixlore.dev>
In-Reply-To: <283805.rc1467614904@nixpkgs.nixlore.dev>
References: <283805@nixpkgs.nixlore.dev> <283805.rc1467614904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283805#discussion_r1468514706
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/emilua/setup-hook.sh b/pkgs/development/interpreters/emilua/setup-hook.sh
> @@ -0,0 +1,8 @@
> +addEmiluaLibPath () {
> +    if test -d "$1/lib/emilua-0.6"
> +    then
> +        export EMILUA_PATH="${EMILUA_PATH-}${EMILUA_PATH:+:}$1/lib/emilua-0.6"

I just realized that I don't need the setupHook. I was only using it to set the path for looking for the plugins. The wrapProgram already does this. So, I changed it to an unhardcoded value. I tested it here, and it works perfectly. 
I was basing it on [this ](https://github.com/NixOS/nixpkgs/blob/f2c670a6089987d6ec564647444c74d43ab8f509/pkgs/development/libraries/gstreamer/core/default.nix)package.
