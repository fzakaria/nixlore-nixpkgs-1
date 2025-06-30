From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: fix desktop entry
Date: Mon, 30 Jun 2025 16:37:45 +0000
Message-ID: <421259.rc2175489443@nixpkgs.nixlore.dev>
In-Reply-To: <421259.rc2175313703@nixpkgs.nixlore.dev>
References: <421259@nixpkgs.nixlore.dev> <421259.rc2175313703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421259#discussion_r2175489443
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -75,11 +73,16 @@ buildDotnetModule (finalAttrs: {
> [...]
> +    }
> +
>      # Desktop entry
>      # As per #308324, use mainProgram from PATH, instead of $out/bin/NexusMods.App
>      install -D -m 444 -t $out/share/applications src/NexusMods.App/com.nexusmods.app.desktop
>      substituteInPlace $out/share/applications/com.nexusmods.app.desktop \
> -      --replace-fail '${"$"}{INSTALL_EXEC}' "${finalAttrs.meta.mainProgram}"
> +      --replace-fail "$(template INSTALL_EXEC)" "${finalAttrs.meta.mainProgram}" \

The issue isn't `substituteInPlace`, but nix's indented string syntax combined with bash's argument syntax.

You can pass `${}` into an indented string using `''${}`, or even `${"\${}"}`, however that conflicts with needing to quote that in single quotes to be a valid bash string. You can't do `'''${}'` for example. Although, you could do `${"'\${}'"}` it's just as ugly as the previous solution.



> If not, could we set `INSTALL_EXEC` and use `envsubst`

We can do something like that, we can use one of the `lib.strings` functions to serialise a bash argument or variable. However we can't use `substituteAll` because a) that expects templates using `@var@` syntax and b) using `substituteAll` is now discouraged in favour of `replaceVars` (which also isn't suitable in this case).

I was already tempted to serialise the string as a bash variable, instead of using a bash function, so I'll do that.
