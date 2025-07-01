From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Tue, 01 Jul 2025 10:23:25 +0000
Message-ID: <417048.rc2177140243@nixpkgs.nixlore.dev>
In-Reply-To: <417048.rc2154308962@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev> <417048.rc2154308962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2177140243
X-GitHub-Login: yajo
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

Did you make sure to add `tag` and remove `rev`? If so, `nix-prefetch` shouldn't fail.

Otherwise you can leave it as it is. It was just a suggestion based on code review, but if it is problematic then don't worry :)
