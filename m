From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix docs: remove `with lib;` from example code
Date: Wed, 06 Mar 2024 16:17:25 +0000
Message-ID: <293767.rc1514773083@nixpkgs.nixlore.dev>
In-Reply-To: <293767.rc1514661595@nixpkgs.nixlore.dev>
References: <293767@nixpkgs.nixlore.dev> <293767.rc1514661595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293767#discussion_r1514773083
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -130,12 +130,12 @@ buildPythonPackage rec {
> [...]
>      description = "Framework for writing tests";
>      homepage = "https://github.com/pytest-dev/pytest";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ domenkozar lovek323 madjar lsix ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ domenkozar lovek323 madjar lsix ];
>    };
>  }

Thanks now I understand your position.

I mostly agree, technically this is true. However, I saw many PRs where people were removing it from some files, especially NixOS modules. Having it on top of the file is definitely confusing and could potentially make the reasoning a bit harder in some cases.

I personally don't like it much, it's confusing and I never feel the need to use it... Only with lists sometimes, but it's rare.

Now, I don't judge what this PR is doing but I believe that using it with parsimony is fine.

IMHO, this PR is right for me, I don't really find a justification for using it, and therefore it should be removed.
