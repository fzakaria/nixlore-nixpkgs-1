From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docling: init at 2.17.0
Date: Tue, 24 Dec 2024 19:10:14 +0000
Message-ID: <359783.rc1896927232@nixpkgs.nixlore.dev>
In-Reply-To: <359783.rc1896523005@nixpkgs.nixlore.dev>
References: <359783@nixpkgs.nixlore.dev> <359783.rc1896523005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359783#discussion_r1896927232
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docling/package.nix b/pkgs/by-name/do/docling/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +      tesserocr
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "docling"
> +  ];
> +

I was waiting for this to build before doing the tests.
Because of tje two missing dependencies this wont work.
I checked yesterday, and it looks pdfium2 is packaged as part of a PR that was never merged, so we should be able to copy tyat.
However the other dependency is pulling different repos to compile them with cmake, its going to be a pain to actually package.
But once these two dependencies are in, yes, i should try to enable tje tests.
