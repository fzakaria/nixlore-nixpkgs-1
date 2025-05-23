From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildstream-plugins: init at 2.4.0
Date: Fri, 23 May 2025 03:31:16 +0000
Message-ID: <398620.rc2103722806@nixpkgs.nixlore.dev>
In-Reply-To: <398620.patch.e449c6cd90b6@nixpkgs.nixlore.dev>
References: <398620@nixpkgs.nixlore.dev> <398620.patch.e449c6cd90b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398620#discussion_r2103722806
X-GitHub-Login: drupol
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

Why no tests ?
Please mention in a comment the reason, or enable them.
