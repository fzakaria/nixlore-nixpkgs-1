From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nf-core: init at 2.12.1
Date: Thu, 15 Aug 2024 18:40:33 +0000
Message-ID: <286496.rc1718843392@nixpkgs.nixlore.dev>
In-Reply-To: <286496.patch.9522662d2d4e@nixpkgs.nixlore.dev>
References: <286496@nixpkgs.nixlore.dev> <286496.patch.9522662d2d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286496#discussion_r1718843392
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nf-core/default.nix b/pkgs/development/python-modules/nf-core/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  meta = {
> +    description = "Python package with helper tools for the nf-core community";
> +    homepage = "https://nf-co.re/tools";
> +    changelog = "https://github.com/nf-core/tools/blob/${src.rev}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ edmundmiller ];
> +    meta.mainProgram = "nf-core";

There is no point in a `meta.meta` attribute right? This should fix evaluation:

```suggestion
    mainProgram = "nf-core";
```
