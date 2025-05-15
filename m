From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: accept posthog 4
Date: Thu, 15 May 2025 11:31:59 +0000
Message-ID: <407112.rc2090961714@nixpkgs.nixlore.dev>
In-Reply-To: <407112.patch.6174410ae7a3@nixpkgs.nixlore.dev>
References: <407112@nixpkgs.nixlore.dev> <407112.patch.6174410ae7a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407112#discussion_r2090961714
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
> @@ -18,6 +18,11 @@ python3.pkgs.buildPythonApplication rec {
>      hash = "sha256-xOlPuPVwfVT7jfBJPqZ5FbOs80HE0k2ZqcA+Jcxh9p4=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "posthog = \"^3.1.0\"" "posthog = \"^4.0.0\""
> +  '';
> +

Have you tried adding it to `pythonRelaxDeps` below?
