From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs and org: backport a security fix
Date: Sun, 23 Jun 2024 22:00:19 +0000
Message-ID: <321871.rc1650193536@nixpkgs.nixlore.dev>
In-Reply-To: <321871.rc1649985896@nixpkgs.nixlore.dev>
References: <321871@nixpkgs.nixlore.dev> <321871.rc1649985896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321871#discussion_r1650193536
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
> @@ -64,6 +64,25 @@ self: let
> [...]
> +          (pkgs.fetchpatch {
> +            url = "https://git.savannah.gnu.org/cgit/emacs/org-mode.git/patch/?id=f4cc61636947b5c2f0afc67174dd369fe3277aa8";
> +            hash = "sha256-bGgsnTSn6SMu1J8P2BfJjrKx2845FCsUB2okcIrEjDg=";
> +            stripLen = 1;
> +          })
> +        ];
> +        postPatch = old.postPatch or "" + "\n" + ''
> +          cd ..

We can use `pushd ..` and `popd` here.  However, in that case, deleting the unpacked source directory is not allowed to avoid the failure of `popd`.  In addition, we have to disable the `buildPhase`.

I just think the `pushd` and `popd` is not worth the effect.  Just `cd ..` is good enough.
