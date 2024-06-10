From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcdreforged: init at 2.12.3
Date: Mon, 10 Jun 2024 09:43:54 +0000
Message-ID: <312413.rc1632959355@nixpkgs.nixlore.dev>
In-Reply-To: <312413.rc1632383252@nixpkgs.nixlore.dev>
References: <312413@nixpkgs.nixlore.dev> <312413.rc1632383252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312413#discussion_r1632959355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcdreforged/package.nix b/pkgs/by-name/mc/mcdreforged/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Fallen-Breath";
> +    repo = "MCDReforged";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-MLub++mkkB/jshpHJXtqgIhs7Gcb4jHUyHqGE65S8A8=";
> +  };
> +
> +  disabled = python3.pkgs.pythonOlder "3.8";

In python3Packages those are partly from older releases and they are added there sometimes but it is not a hard requirement for EOL python versions. If it is regarding a current python version then it should be added, to avoid the failing builds on hydra.

But since this is a standalone package, the disabled lines are not doing anything, since someone would need to overwrite python3 with python37 or so and that will fail at many other points already. So you can just drop this line with the next PR to the package to keep things clean.
