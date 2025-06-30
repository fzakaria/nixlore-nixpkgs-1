From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: fix desktop entry
Date: Mon, 30 Jun 2025 17:17:01 +0000
Message-ID: <421259.rc2175551772@nixpkgs.nixlore.dev>
In-Reply-To: <421259.rc2175313703@nixpkgs.nixlore.dev>
References: <421259@nixpkgs.nixlore.dev> <421259.rc2175313703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421259#discussion_r2175551772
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

> something like `\\''${INSTALL_EXEC}`

Looking more closely, you're right that would work. It'd render as the bash literal `\${INSTALL_EXEC}`, meaning we wouldn't need single quotes around the shell arg.

Personally, I think I prefer the `toShellVars` approach though... It removes all ambiguity regarding what's being escaped for nix and what's being escaped for bash :thinking:
