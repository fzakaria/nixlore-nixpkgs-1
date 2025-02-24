From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] py7zr: init at 0.22.0; pyppmd: init at 1.1.1; pybcj: init at 1.0.3; multivolumefile: init at 0.2.3; inflate64: init at 1.0.1
Date: Mon, 24 Feb 2025 09:18:50 +0000
Message-ID: <384329.rc1967259784@nixpkgs.nixlore.dev>
In-Reply-To: <384329.rc1967183288@nixpkgs.nixlore.dev>
References: <384329@nixpkgs.nixlore.dev> <384329.rc1967183288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384329#discussion_r1967259784
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/multivolumefile/default.nix b/pkgs/development/python-modules/multivolumefile/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  };
> +
> +  postPatch = ''
> +    # Fix typo: `tools` -> `tool`
> +    # upstream PR: https://codeberg.org/miurahr/multivolume/pulls/9
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'tools.setuptools_scm' 'tool.setuptools_scm'
> +  '';

Done, and thanks for the explanation!
