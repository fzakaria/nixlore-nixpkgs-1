From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencamlib: init at 2023.01.11, and use in freecad
Date: Sun, 20 Apr 2025 14:57:16 +0000
Message-ID: <400063.rc2051742161@nixpkgs.nixlore.dev>
In-Reply-To: <400063.patch.b3c14f245671@nixpkgs.nixlore.dev>
References: <400063@nixpkgs.nixlore.dev> <400063.patch.b3c14f245671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400063#discussion_r2051742161
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opencamlib/default.nix b/pkgs/development/python-modules/opencamlib/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'version = "2022.12.18"' 'version = "${version}"'
> +  '';
> +
> +  dontUseCmakeConfigure = true;
> +  CMAKE_ARGS = "-DVERSION_STRING=${version} -DBoost_USE_STATIC_LIBS=OFF";

`CMAKE_ARGS` -> `env.CMAKE_ARGS`
