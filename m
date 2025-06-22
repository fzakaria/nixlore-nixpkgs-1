From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildstream-plugins: init at 2.4.0
Date: Sun, 22 Jun 2025 20:58:26 +0000
Message-ID: <398620.rc2160489091@nixpkgs.nixlore.dev>
In-Reply-To: <398620.rc2103722806@nixpkgs.nixlore.dev>
References: <398620@nixpkgs.nixlore.dev> <398620.rc2103722806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398620#discussion_r2160489091
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins/default.nix b/pkgs/development/python-modules/buildstream-plugins/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    setuptools
> +  ];
> +
> +  # Do not run pyTest, causes infinite recursion as `buildstream-plugins`
> +  # depends on `Buildstream`, and vice-versa for tests.
> +  # May be fixable by skipping certain tests? TODO.
> +
> +  pythonImportsCheck = [ "buildstream_plugins" ];

Hi @drupol, I've edited the comment in that diff, and I hope it's a bit more clear. The Buildstream package generally requires this in its `PYTHONPATH`.
