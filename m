From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.gn-mode: init
Date: Sun, 15 Sep 2024 23:03:54 +0000
Message-ID: <342124.rc1760380131@nixpkgs.nixlore.dev>
In-Reply-To: <342124@nixpkgs.nixlore.dev>
References: <342124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342124#discussion_r1760380131
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/gn-mode/package.nix
> @@ -0,0 +1,18 @@
> +{
> +  gn,
> +  melpaBuild,
> +}:
> +
> +melpaBuild {
> +  pname = "gn-mode";
> +  inherit (gn) src version;

`gn.version` is "2020-03-09", but Emacs wants "2020.03.09".

```suggestion
  inherit (gn) src;
  version = "0-unstable-${gn.version}";
```
