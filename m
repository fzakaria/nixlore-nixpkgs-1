From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] convert elisp packages to melpaBuild
Date: Sun, 07 Jan 2024 23:29:55 +0000
Message-ID: <279195.rc1444092955@nixpkgs.nixlore.dev>
In-Reply-To: <279195.patch.3859102c6637@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev> <279195.patch.3859102c6637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195#discussion_r1444092955
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
> @@ -1,34 +1,42 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "Somelauw";
>      repo = "evil-markdown";
>      rev = "8e6cc68af83914b2fa9fd3a3b8472573dbcef477";
>      hash = "sha256-HBBuZ1VWIn6kwK5CtGIvHM1+9eiNiKPH0GUsyvpUVN8=";
>    };
> +in
> +melpaBuild rec {

I guess one purpose of your `let ... in` is to avoid `rec` and this one is indeed redundant.

```suggestion
melpaBuild {
```
