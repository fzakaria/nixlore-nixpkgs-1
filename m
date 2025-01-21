From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: make cairo optional
Date: Tue, 21 Jan 2025 13:36:37 +0000
Message-ID: <375289.rc1923743952@nixpkgs.nixlore.dev>
In-Reply-To: <375289.patch.4fc79e674c33@nixpkgs.nixlore.dev>
References: <375289@nixpkgs.nixlore.dev> <375289.patch.4fc79e674c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375289#discussion_r1923743952
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -342,6 +343,12 @@ mkDerivation (finalAttrs: {
> [...]
>        libtiff
>      ]
> +    ++ lib.optionals withCairo [
> +      cairo
> +    ]
> +    ++ lib.optionals (withX && !withCairo) [
> +      libXft
> +    ]

```suggestion
```

Sorry, I should have been more clear.  `libxft` does not seem to be a common use case.  To keep this file simple, it might be better to add only minimal support for it, i.e., making cairo optional.

Users who want `libxft` can override Emacs like this:

```nix
(emacs.override { withCairo = false; }).overrideAttrs (old: {
  buildInputs = old.buildInputs or [ ] ++ [ pkgs.libxft ];
  configureFlags = old.configureFlags or [ ] ++ lib.withFeature true "xft"
})
```

I do not have a strong opinion on this though, which means I am fine with merging this PR as is.  WDYT?
