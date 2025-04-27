From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-up: unbreak
Date: Sun, 27 Apr 2025 08:40:46 +0000
Message-ID: <402064.rc2062564711@nixpkgs.nixlore.dev>
In-Reply-To: <402064.rc2061438143@nixpkgs.nixlore.dev>
References: <402064@nixpkgs.nixlore.dev> <402064.rc2061438143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402064#discussion_r2062564711
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-up/package.nix b/pkgs/by-name/gi/git-up/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  dependencies = with python3Packages; [
> +    colorama
> +    gitpython
> +    termcolor
> +  ];
> +
> +  nativeCheckInputs = [
> +    git

Okay, I see. We need some `git` in PATH during `preCheck` to set up user configuration. Ideally we would use host's `git` for that but it's not obvious to me how to achieve that. It's not really in scope of this PR though so feel free to resolve.
