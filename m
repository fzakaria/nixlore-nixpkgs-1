From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: relax dulwich dependency
Date: Sun, 28 Apr 2024 14:30:09 +0000
Message-ID: <307476.rc1582191841@nixpkgs.nixlore.dev>
In-Reply-To: <307476.rc1582191326@nixpkgs.nixlore.dev>
References: <307476@nixpkgs.nixlore.dev> <307476.rc1582191326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307476#discussion_r1582191841
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/unwrapped.nix b/pkgs/tools/package-management/poetry/unwrapped.nix
> @@ -54,6 +54,10 @@ buildPythonPackage rec {
>      installShellFiles
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace pyproject.toml --replace 'dulwich = "^0.21.2"' 'dulwich = "*"'
> +  '';

Changed to use `pythonRelaxDepsHook`
