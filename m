From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: fix desktop entry
Date: Mon, 30 Jun 2025 15:09:31 +0000
Message-ID: <421259.rc2175313703@nixpkgs.nixlore.dev>
In-Reply-To: <421259.patch.8d70e8957ef0@nixpkgs.nixlore.dev>
References: <421259@nixpkgs.nixlore.dev> <421259.patch.8d70e8957ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421259#discussion_r2175313703
X-GitHub-Login: l0b0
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

Doesn't `substituteInPlace` support escaping of dollar signs by doing something like `\\''${INSTALL_EXEC}`? I feel like that would be simpler than the current solution. If not, could we set `INSTALL_EXEC` and use `envsubst`?
