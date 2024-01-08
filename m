From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] convert elisp packages to melpaBuild
Date: Mon, 08 Jan 2024 07:28:50 +0000
Message-ID: <279195.rc1444240892@nixpkgs.nixlore.dev>
In-Reply-To: <279195@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195#discussion_r1444240892
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
> @@ -1,33 +1,8 @@
> [...]
> -        sha256 = "09pfyp27m35sv340xarhld7xx2vv5fs5xj4418709iw6l6hpk853";
> -      };
> -    };
> -
> -  in [ promise semaphore ]);
> -
> +  emacsEnv = pkgs.emacs.pkgs.withPackages(epkgs: with epkgs; [
> +    promise semaphore ]);

Does the manual update script still work after this change?  I made this change a few months ago and found that this change broke the manual update script.

I am not sure if this change is desirable because pinning some dependencies makes the manual update script more stable.  Also, `trivialBuild` works perfectly well here.  That's why I only mention changing `trivialBuild` of manual packages in the tracking issue.
