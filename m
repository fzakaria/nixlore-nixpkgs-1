From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 05 Jul 2025 09:52:05 +0000
Message-ID: <371092.rc2187030710@nixpkgs.nixlore.dev>
In-Reply-To: <371092.r2989705472@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.r2989705472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2187030710
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -150,8 +150,10 @@ let
>    passthru =
>      let
>        # When we override the interpreter we also need to override the spliced versions of the interpreter
> -      # bluez is excluded manually to break an infinite recursion.
> -      inputs' = lib.filterAttrs (n: v: n != "bluez" && n != "passthruFun" && !lib.isDerivation v) inputs;
> +      # bluez and openssl are excluded manually to break infinite recursions.
> +      inputs' = lib.filterAttrs (
> +        n: v: n != "bluez" && n != "openssl" && n != "passthruFun" && !lib.isDerivation v

Should we maybe switch to `elem` now?
