From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pywal16: 3.6.0 -> 3.7.2; add {manpage,optional-dependencies,updateScript}
Date: Wed, 11 Dec 2024 10:52:42 +0000
Message-ID: <359741.rc1879842190@nixpkgs.nixlore.dev>
In-Reply-To: <359741.rc1879719442@nixpkgs.nixlore.dev>
References: <359741@nixpkgs.nixlore.dev> <359741.rc1879719442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359741#discussion_r1879842190
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
> @@ -3,33 +3,56 @@
> [...]
> +  build-system = [ python3.pkgs.setuptools ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
>  
>    nativeCheckInputs = [
>      python3.pkgs.pytestCheckHook
>      imagemagick
>    ];

`puwal16` attempts to access the `HOME` env, but `versionCheckHook` runs in a `clean` environment without  it.

> It does so in a clean environment (using env --ignore-environment), and it checks for the ${version} string in both the stdout and the stderr of the command. It will report to you in the build log the output it received and it will fail the build if it failed to find ${version}.
