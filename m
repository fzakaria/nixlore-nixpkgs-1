From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Sun, 31 Aug 2025 17:47:57 +0000
Message-ID: <417048.rc2312563705@nixpkgs.nixlore.dev>
In-Reply-To: <417048.rc2312553555@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.rc2312553555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2312563705
X-GitHub-Login: r-vdp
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

Ah, I didn't see that comment, sorry. The `tag` attribute is preferred because it avoids git getting confused when the repo contains a commit whose commit hash has the tag as a prefix, or a branch with the same name. And the `refs/tags/` is also rather verbose.
So I would opt to add `rev = null` with a comment to explain why it is needed for now.
