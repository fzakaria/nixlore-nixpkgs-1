From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 21:51:17 +0000
Message-ID: <354836.rc1835533357@nixpkgs.nixlore.dev>
In-Reply-To: <354836.rc1835529950@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.rc1835529950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835533357
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-rich/default.nix b/pkgs/development/python-modules/django-rich/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-2Pf40+SxjaG9h4clrscnGOmyXoJLJGWM02iw1SdaQpE=";
> +  };
> +
> +  postPatch = ''
> +    # Disable coverage testing
> +    echo "" > tests/testapp/__init__.py
> +  '';

It's using `coverage`, not `pytest-cov`, which is why I used this patch instead.
