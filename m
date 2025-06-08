From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_radicle-node:_1.1_=E2=86=92_1.2?=
Date: Sun, 08 Jun 2025 17:59:03 +0000
Message-ID: <413302.rc2134786623@nixpkgs.nixlore.dev>
In-Reply-To: <413302.patch.afa09e5e8525@nixpkgs.nixlore.dev>
References: <413302@nixpkgs.nixlore.dev> <413302.patch.afa09e5e8525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413302#discussion_r2134786623
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
> @@ -19,20 +19,21 @@
> [...]
> -    hash = "sha256-M4oz9tWjI/eqV4Gz1b512MEmvsZ5u3R9y6P9VeeH9CA=";
> +    rev = "refs/namespaces/z6MkireRatUThvd3qzfKht1S44wpm4FEWSSa4PRMTSQZ3voM/refs/tags/v${version}";
> +    hash = "sha256-yfO7iM/gl6LkHS2VFqPdMfdrLj9bCHkdxYnZ11neVTk=";
> +    leaveDotGit = true;
> +    postFetch = ''
> +      git -C $out rev-parse HEAD > $out/.git_head
> +      rm -rf $out/.git
> +    '';

```suggestion
    hash = "sha256-AWgLhL6GslE3r2FcZu2imV5ZtEKlUD+a4C5waRGO2lM=";
    leaveDotGit = true;
    postFetch = ''
      git -C $out rev-parse HEAD > $out/.git_head
      git -C $out log -1 --pretty=%ct HEAD > $out/.git_time
      rm -rf $out/.git
    '';
```
