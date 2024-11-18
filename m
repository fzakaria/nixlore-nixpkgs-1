From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] calibre-web: 0.6.22 -> 0.6.24
Date: Mon, 18 Nov 2024 07:54:28 +0000
Message-ID: <356882.rc1846035368@nixpkgs.nixlore.dev>
In-Reply-To: <356882@nixpkgs.nixlore.dev>
References: <356882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356882#discussion_r1846035368
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py7zr/default.nix b/pkgs/development/python-modules/py7zr/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +      coverage
> +      coveralls
> +    ];
> +
> +    test_compat = [ libarchive-c ];
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook ] ++ lib.flatten (lib.attrValues optional-dependencies);

pytest-cov-stub should bs used instead of pytest-cov. It provides the flags without doing any of the testing, which saves time and energy during builds.
