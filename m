From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add-determinism: init at 0.5.0
Date: Fri, 31 Jan 2025 01:15:09 +0000
Message-ID: <376957.rc1936527838@nixpkgs.nixlore.dev>
In-Reply-To: <376957.patch.845471603aee@nixpkgs.nixlore.dev>
References: <376957@nixpkgs.nixlore.dev> <376957.patch.845471603aee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376957#discussion_r1936527838
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/add-determinism/package.nix b/pkgs/by-name/ad/add-determinism/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  passthru = { inherit pyEnv marshalparser; };
> +
> +  nativeBuildInputs = [
> +    pyEnv
> +    pkg-config
> +  ];
> +
> +  propagatedBuildInputs = [ pyEnv ];

We should wrap the resulting binary instead, otherwise it won't work outside of stdenv.
