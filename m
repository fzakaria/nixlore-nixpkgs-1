From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 19 Nov 2023 18:26:34 +0000
Message-ID: <265735.rc1398471580@nixpkgs.nixlore.dev>
In-Reply-To: <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev> <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#discussion_r1398471580
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/bin.nix b/pkgs/development/python-modules/pypdfium2/bin.nix
> @@ -0,0 +1,147 @@
> [...]
> +          repo = "ctypesgen";
> +          rev = version;
> +          hash = "sha256-VqZ7Xn/7mrBjzIA7RUQt4WkrOttJMb4XmFWPpGtPfHY=";
> +        };
> +
> +        # This package uses setuptools-scm to derive the version from the git repo (which we don't have),
> +        # so use this environment variable to set it manually instead.
> +        SETUPTOOLS_SCM_PRETEND_VERSION = "1.1.1+g${version}"; # we use the most recent tag and append the git version

```suggestion
        env.SETUPTOOLS_SCM_PRETEND_VERSION = "1.1.1+g${src.rev}"; # the most recent tag + git version
```
