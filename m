From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Fri, 20 Jun 2025 12:57:06 +0000
Message-ID: <417048.rc2158904303@nixpkgs.nixlore.dev>
In-Reply-To: <417048.rc2154308962@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.rc2154308962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2158904303
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/source/package.nix b/pkgs/by-name/jo/joplin-desktop/source/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +  inherit (releaseData) version;
> +
> +  passthru.updateScript = ./update.py;
> +
> +  src = fetchFromGitHub {
> +    owner = "laurent22";
> +    repo = "joplin";
> +    rev = "refs/tags/v${finalAttrs.version}";

It is, but it causes an error in nix-prefetch in the update script for some reason:
```
fetchFromGitHub requires one of either `rev` or `tag` to be provided (not both)
```

As a workaround `rev = null` can be added, or extending the nix-prefetch flags with `--rev --expr null`.

I thought the way I did it would be the simplest, but if using `tag` is much preferred then I can of course add one of these workarounds.
