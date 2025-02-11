From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysaml2: 7.5.0 -> 7.5.2
Date: Tue, 11 Feb 2025 21:36:06 +0000
Message-ID: <381222.rc1951643088@nixpkgs.nixlore.dev>
In-Reply-To: <381222.rc1951587225@nixpkgs.nixlore.dev>
References: <381222@nixpkgs.nixlore.dev> <381222.rc1951587225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381222#discussion_r1951643088
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12419,6 +12419,16 @@ self: super: with self; {
> [...]
> +    src = pkgs.fetchFromGitHub {
> +      owner = "pyca";
> +      repo = "pyopenssl";
> +      tag = version;
> +      hash = "sha256-/TQnDWdycN4hQ7ZGvBhMJEZVafmL+0wy9eJ8hC6rfio=";
> +    };
> +  });
> +

Some dependents of pysaml2 (i.e. seahub) also depend directly on pyopenssl, and so they have to also somehow use the same version. pysaml2 could maybe expose it but that seems more complicated.
