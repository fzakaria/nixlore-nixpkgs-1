From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lenovo-legion: format version string, change comment
Date: Mon, 21 Oct 2024 07:02:15 +0000
Message-ID: <349682.rc1808211703@nixpkgs.nixlore.dev>
In-Reply-To: <349682.patch.b8f84d500559@nixpkgs.nixlore.dev>
References: <349682@nixpkgs.nixlore.dev> <349682.patch.b8f84d500559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349682#discussion_r1808211703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
> @@ -30,15 +30,15 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> +    # only application (legion-linux-gui) was installed, service (legiond) not installed,
> +    # so we only need to fixup files related to the application
>      # version
>      substituteInPlace ./setup.cfg \
> -      --replace-fail "_VERSION" "${version}"
> -
> +      --replace-fail "_VERSION" "${builtins.head (lib.splitString "-" version)}"
>      # /etc

I still don't get what those comments mean 😅
