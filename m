From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Sat, 31 Aug 2024 19:58:23 +0000
Message-ID: <331150.rc1739912924@nixpkgs.nixlore.dev>
In-Reply-To: <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev> <331150.patch.631c290176cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#discussion_r1739912924
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -55,10 +86,41 @@ buildDotnetModule (finalAttrs: {
> [...]
> +  # Most desktop entries in nixpkgs seem to use pname, but is that just for historical reasons?
> +  # Note: the appstream file lists the "desktop-id" launchable as "com.nexusmods.app.desktop"
> +  # Other packages seem to interpolate `pname` in the install paths - should I use `finalAttrs.pname`?
> +  postInstall = ''
> +    # Desktop entry
> +    install -D -m 444 -t $out/share/applications src/NexusMods.App/com.nexusmods.app.desktop
> +    substituteInPlace $out/share/applications/com.nexusmods.app.desktop \
> +      --replace-fail '${"$"}{INSTALL_EXEC}' "$out/bin/NexusMods.App"

Reading https://github.com/NixOS/nixpkgs/issues/308324, it seems using an absolute path here is bad practice.

Perhaps `'${INSTALL_EXEC}'` should be replaced with `finalAttrs.meta.mainProgram`, to match `lib.getExe`'s behaviour?
