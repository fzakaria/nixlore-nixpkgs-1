From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-ice: init at 2025.04.06
Date: Wed, 11 Jun 2025 15:36:17 +0000
Message-ID: <415799.rc2140508172@nixpkgs.nixlore.dev>
In-Reply-To: <415799.patch.66bdeb21acc4@nixpkgs.nixlore.dev>
References: <415799@nixpkgs.nixlore.dev> <415799.patch.66bdeb21acc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415799#discussion_r2140508172
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    rm -rf others README.md .git*
> +
> +    mv default.yaml rime_ice_suggestion.yaml

What are the pros and cons of this renaming? Probably @wrvsrx has some ideas.

Context:
- https://github.com/iDvel/rime-ice/issues/1064
- #342933

---

It has been more than half a year since I reviewed #342933.  As a result, I have cache missing issues with rime now.

I do not have a strong opinion on this renaming.  I think it is acceptable to merge this PR and overhaul rime packages in Nixpkgs later.
