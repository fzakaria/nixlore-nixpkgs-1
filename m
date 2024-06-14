From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor Nixpkgs doc improvements
Date: Fri, 14 Jun 2024 18:50:28 +0000
Message-ID: <319875.rc1640223307@nixpkgs.nixlore.dev>
In-Reply-To: <319875.patch.2ea14202cc51@nixpkgs.nixlore.dev>
References: <319875@nixpkgs.nixlore.dev> <319875.patch.2ea14202cc51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319875#discussion_r1640223307
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -99,20 +100,30 @@ in pkgs.stdenv.mkDerivation {
> [...]
> +        file.hasExt "md"
> +        || file.hasExt "md.in"
> +      ) ./.)
> +      ./style.css
> +      ./anchor-use.js
> +      ./anchor.min.js
> +      ./manpage-urls.json
> +    ];

I was interested in the difference, so I built the derivation on master and on this PR:

```
$ $ diff -u4 -r /nix/store/w483x0vv260dikx0wzl49kf6zkd5i673-doc /nix/store/j1nq1anc8hc6gai6h7ib7rv9jjcs9aq5-source
Only in /nix/store/w483x0vv260dikx0wzl49kf6zkd5i673-doc: common.nix
Only in /nix/store/w483x0vv260dikx0wzl49kf6zkd5i673-doc: default.nix
Only in /nix/store/w483x0vv260dikx0wzl49kf6zkd5i673-doc: doc-support
Only in /nix/store/w483x0vv260dikx0wzl49kf6zkd5i673-doc/functions: library
Only in /nix/store/w483x0vv260dikx0wzl49kf6zkd5i673-doc: old
Only in /nix/store/w483x0vv260dikx0wzl49kf6zkd5i673-doc: shell.nix
Only in /nix/store/w483x0vv260dikx0wzl49kf6zkd5i673-doc: tests
```

This does make me think that this would be less error-prone to _exclude_ the following file types:

1. `.nix`
2. `.py`
3. `.txt` (but also: consider removing `doc/old/cross.txt`.)
