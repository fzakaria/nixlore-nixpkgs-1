From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Tue, 24 Sep 2024 17:26:24 +0000
Message-ID: <331150.rc1773754917@nixpkgs.nixlore.dev>
In-Reply-To: <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1773754917
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -32,45 +54,92 @@ buildDotnetModule (finalAttrs: {
> [...]
> +  # Note: the appstream file lists the "desktop-id" launchable as "com.nexusmods.app.desktop"
> +  # Other packages seem to interpolate `pname` in the install paths - should I use `finalAttrs.pname`?
> +  postInstall = ''
> +    # Desktop entry
> +    # As per #308324, use mainProgram from PATH, instead of $out/bin/NexusMods.App
> +    install -D -m 444 -t $out/share/applications src/NexusMods.App/com.nexusmods.app.desktop
> +    substituteInPlace $out/share/applications/com.nexusmods.app.desktop \
> +      --replace-fail '${"$"}{INSTALL_EXEC}' "${finalAttrs.meta.mainProgram}"

Does anyone have views on this? I'd ideally like to resolve the FIXME before merging.
