From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Sun, 31 Aug 2025 18:20:44 +0000
Message-ID: <417048.rc2312574426@nixpkgs.nixlore.dev>
In-Reply-To: <417048.rc2312553555@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.rc2312553555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2312574426
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
> @@ -1,26 +1,226 @@
> [...]
> +  passthru.updateScript = ./update.py;
>  
> -  releaseData = lib.importJSON ./release-data.json;
> -  src = fetchurl releaseData.${system} or throwSystem;
> +  src = fetchFromGitHub {
> +    owner = "laurent22";
> +    repo = "joplin";
> +    rev = "refs/tags/v${finalAttrs.version}";

`rev = null` in the derivation didn't work for some reason (it did back then). So I've added the workaround in the update script. Seems more fitting anyway when I think about it, since it's only relevant there.
