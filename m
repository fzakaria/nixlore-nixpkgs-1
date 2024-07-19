From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacswiki snippets: cleanup
Date: Fri, 19 Jul 2024 11:53:45 +0000
Message-ID: <328074.rc1684263449@nixpkgs.nixlore.dev>
In-Reply-To: <328074.rc1682047311@nixpkgs.nixlore.dev>
References: <328074@nixpkgs.nixlore.dev> <328074.rc1682047311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328074#discussion_r1684263449
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -7,6 +7,8 @@ in
>  {
>    inherit (pkgs) emacspeak;
>  
> +  emacswiki = callPackage ./manual-packages/emacswiki { };

> Not sure what you mean, but `emacswiki.src` is updated frequently. See https://github.com/emacsmirror/emacswiki.org/commits/master/ .

The EmacsWiki is modified potentially daily. However, most of Elisp codes aren't. 
Indeed the perl-completion you cited was not touched since its inception nine years ago.

In this sense, we could just update this blob once a year.

> The `emacswiki = callPackage ./manual-packages/emacswiki { };` and `inherit (emacswiki) version src;` pattern actually makes wiki packages in Nixpkgs less secure because their maintainer cannot control `src`.

It is not hard to write something like `grabEmacsWiki { rev = ""; hash = ""; }`.

------

Nonetheless you are correct. Let's undo this.
