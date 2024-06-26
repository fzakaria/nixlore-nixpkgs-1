From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs and org: backport a security fix
Date: Wed, 26 Jun 2024 02:13:15 +0000
Message-ID: <321871.rc1653833047@nixpkgs.nixlore.dev>
In-Reply-To: <321871.rc1649985896@nixpkgs.nixlore.dev>
References: <321871@nixpkgs.nixlore.dev> <321871.rc1649985896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321871#discussion_r1653833047
X-GitHub-Login: hraban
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

fwiw for future reference: you can use a subshell to sidestep all of this:

```bash
(
  cd some/dir
  foo-cmd a b
  bar-cmd x y
)
```

This way you don't have to juggle directory stacks and you don't have to worry about anything which potentially exits early. (technically it also survives the subshell deleting the working directory of the parent shell tho at that point I'm not sure it's still a good idea 😂)
