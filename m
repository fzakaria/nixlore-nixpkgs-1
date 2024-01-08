From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] convert elisp packages to melpaBuild
Date: Mon, 08 Jan 2024 07:38:11 +0000
Message-ID: <279195.rc1444246796@nixpkgs.nixlore.dev>
In-Reply-To: <279195.rc1444240892@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev> <279195.rc1444240892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195#discussion_r1444246796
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

Oh, just find that you add the pinned version of `async-await`, `promise` and `semaphore` to manual packages, which shadows newer version of them on MELPA.  I do not think that is a good idea.
