From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 19 Nov 2023 17:07:14 +0000
Message-ID: <265735.rc1398458724@nixpkgs.nixlore.dev>
In-Reply-To: <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev> <265735.patch.a21d9b3da0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#discussion_r1398458724
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mplcursors/default.nix b/pkgs/development/python-modules/mplcursors/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "mplcursors";
> +    rev = "v${version}";
> +    hash = "sha256-qtFhSl7ZThAsXXOs1I9dk/ymlwNjr6rHmN6lItX9CdE=";
> +  };
> +
> +  # This package uses setuptools-scm to derive the version from the git repo (which we don't have),
> +  # so use this environment variable to set it manually instead.
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;

This is a common case. Context is inferrable
```suggestion
  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
```
