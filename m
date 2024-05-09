From: "FlyingWombat" <FlyingWombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Thu, 09 May 2024 23:51:43 +0000
Message-ID: <305316.rc1596107579@nixpkgs.nixlore.dev>
In-Reply-To: <305316.patch.970d7461074c@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev> <305316.patch.970d7461074c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#discussion_r1596107579
X-GitHub-Login: FlyingWombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/package.nix b/pkgs/by-name/xo/xonsh/package.nix
> @@ -1,23 +1,122 @@
> [...]
>  let
> -  xonsh-unwrapped = callPackage ./unwrapped.nix { };
> -  inherit (xonsh-unwrapped.passthru) python;
> +  # workaround for "Bad file descriptor in prompt_toolkit > 3.0.40"
> +  # https://github.com/xonsh/xonsh/issues/5241
> +  # https://github.com/prompt-toolkit/python-prompt-toolkit/issues/1853
> +  prompt-toolkit' = python3.pkgs.prompt-toolkit.overridePythonAttrs (old: {
> +    version = "3.0.40";

Xonsh just [rolled back](https://github.com/xonsh/xonsh/pull/5403) to prompt-toolkit 3.0.39, since there are still similar issues popping up with 3.0.40.
