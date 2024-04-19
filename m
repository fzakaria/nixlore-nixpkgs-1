From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: refactor
Date: Fri, 19 Apr 2024 19:59:13 +0000
Message-ID: <305316.rc1572885529@nixpkgs.nixlore.dev>
In-Reply-To: <305316.patch.970d7461074c@nixpkgs.nixlore.dev>
References: <305316@nixpkgs.nixlore.dev> <305316.patch.970d7461074c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305316#discussion_r1572885529
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/package.nix b/pkgs/by-name/xo/xonsh/package.nix
> @@ -1,23 +1,122 @@
> [...]
> +    preCheck = ''
> +      export HOME=$TMPDIR
> +    '';
> +
> +    passthru = {
> +      shellPath = "/bin/xonsh";
> +      python = python3; # To the wrapper
> +      wrapper = callPackage ./wrapper.nix { };

So `xonsh` now becomes `xonsh.wrapper`?
