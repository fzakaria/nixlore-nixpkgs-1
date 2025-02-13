From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysaml2: 7.5.0 -> 7.5.2
Date: Thu, 13 Feb 2025 14:33:26 +0000
Message-ID: <381222.rc1954614309@nixpkgs.nixlore.dev>
In-Reply-To: <381222.rc1951587225@nixpkgs.nixlore.dev>
References: <381222@nixpkgs.nixlore.dev> <381222.rc1951587225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381222#discussion_r1954614309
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

Yes, but in that case they would have to remove pyopenssl from their list of direct dependencies. It's only a stylistic choice at this point, but IMO it would be better for the derivations to keep their direct dependencies explicit if possible.
