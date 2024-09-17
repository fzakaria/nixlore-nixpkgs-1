From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ani-cli: only add the player to the PATH as a fallback, format, add diniamo as a maintainer
Date: Tue, 17 Sep 2024 21:11:41 +0000
Message-ID: <339034.rc1764021949@nixpkgs.nixlore.dev>
In-Reply-To: <339034.rc1764012367@nixpkgs.nixlore.dev>
References: <339034@nixpkgs.nixlore.dev> <339034.rc1764012367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339034#discussion_r1764021949
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -1,63 +1,72 @@
> [...]
>      runHook preInstall
>  
>      install -Dm755 ani-cli $out/bin/ani-cli
>  
>      wrapProgram $out/bin/ani-cli \
> -      --prefix PATH : ${lib.makeBinPath runtimeDependencies}
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs} \
> +      ${lib.optionalString (builtins.length players > 0) "--suffix PATH : ${lib.makeBinPath players}"}

It doesn't, I tested that. It's also done in many other places in nixpkgs, like https://github.com/NixOS/nixpkgs/blob/6527cfa15bfbebd00e480aa9cab6ad74e5b18a04/pkgs/games/papermc/derivation.nix#L24-L26 (found from a quick search). The empty line after is probably a requirement though.
