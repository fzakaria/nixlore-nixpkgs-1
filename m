From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildstream-plugins: init at 2.4.0
Date: Tue, 03 Jun 2025 15:47:35 +0000
Message-ID: <398620.rc2124296425@nixpkgs.nixlore.dev>
In-Reply-To: <398620.rc2103722806@nixpkgs.nixlore.dev>
References: <398620@nixpkgs.nixlore.dev> <398620.rc2103722806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398620#discussion_r2124296425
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

I did explain in the comment above in that diff, but essentially, `buildstream_plugins` depends on `buildstream`, and vice versa. It would be a lot of tests to disable, rendering the result the same as disabling tests. I can't yet find a way around this.
