From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacsPackages: clean the bulk-updating scripts
Date: Tue, 04 Mar 2025 04:16:03 +0000
Message-ID: <351056.rc1978579919@nixpkgs.nixlore.dev>
In-Reply-To: <351056@nixpkgs.nixlore.dev>
References: <351056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351056#discussion_r1978579919
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/emacs.section.md b/doc/packages/emacs.section.md
> @@ -97,9 +113,13 @@ You can install it like any other packages via `nix-env -iA myEmacs`. However, t
>  }
>  ```
>  
> -This provides a fairly full Emacs start file. It will load in addition to the user's personal config. You can always disable it by passing `-q` to the Emacs command.
> +This provides a fairly full Emacs start file. It will be loaded in addition to the user's personal config. Further, it can be disabled at will: Emacs accepts the command-line argument `--no-init-file` (short form `-q`) to not load the init files.

> it can be disabled at will  ... `-q`) to not load the init files

This is a bit confusing.

Presumably, it refers to `default.el`.  However, `-q` makes Emacs not load both `default.el` and `init.el`.

We should first mention that `inhibit-default-init` in `init.el` can prevents `default.el` from being loaded.  Then we mention `-q` make both of them not be loaded.
