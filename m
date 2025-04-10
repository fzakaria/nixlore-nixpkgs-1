From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bezier: init at 2024.6.20
Date: Thu, 10 Apr 2025 06:34:31 +0000
Message-ID: <396039.rc2036607370@nixpkgs.nixlore.dev>
In-Reply-To: <396039.patch.6dd4a9ff9eff@nixpkgs.nixlore.dev>
References: <396039@nixpkgs.nixlore.dev> <396039.patch.6dd4a9ff9eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396039#discussion_r2036607370
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bezier/default.nix b/pkgs/development/python-modules/bezier/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = "bezier";
> +    tag = version;
> +    hash = "sha256-TH3x6K5S3uV/K/5e+TXCSiJsyJE0tZ+8ZLc+i/x/fV8=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ numpy ];

Please add the optional dependencies as well. bezier has this [list of optional dependencies](https://github.com/dhermes/bezier/blob/main/setup.py#L79), and this is the [nixpkgs documentation for adding optional-dependencies](https://nixos.org/manual/nixpkgs/unstable/#python-optional-dependencies).
