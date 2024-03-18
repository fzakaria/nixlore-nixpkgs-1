From: "hennk" <hennk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-poeblix: init at 0.10.0
Date: Mon, 18 Mar 2024 23:33:45 +0000
Message-ID: <295651.rc1529457340@nixpkgs.nixlore.dev>
In-Reply-To: <295651.rc1527630200@nixpkgs.nixlore.dev>
References: <295651@nixpkgs.nixlore.dev> <295651.rc1527630200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295651#discussion_r1529457340
X-GitHub-Login: hennk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix b/pkgs/tools/package-management/poetry/plugins/poetry-plugin-poeblix.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];
> +
> +  # infinite recursion with poetry
> +  doCheck = false;
> +  pythonImportsCheck = [];

To be honest, I basically adapted the package of one of the existing poetry plugins. I just checked, and it builds fine without deactivating the checks, so I removed those lines
