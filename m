From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] waydroid-helper: fix dependencies and `WrapperArgs` issues
Date: Fri, 13 Jun 2025 15:00:29 +0000
Message-ID: <412027.rc2145287639@nixpkgs.nixlore.dev>
In-Reply-To: <412027.patch.9e862097f663@nixpkgs.nixlore.dev>
References: <412027@nixpkgs.nixlore.dev> <412027.patch.9e862097f663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412027#discussion_r2145287639
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
> @@ -54,6 +55,7 @@ python3Packages.buildPythonApplication rec {
>      pkg-config
>      wrapGAppsHook4
>      desktop-file-utils
> +    fakeroot

wrap `waydroid-cli` with `wrapProgram $out/bin/waydroid-cli --prefix PATH : ${lib.makeBinPath [ fakeroot ]}`. By browsing the code I don't think it's needed at build time.

Also `bash` probably needs to be in `buildInputs` to correctly fix the shebang for waydroid-cli. Not sure.
