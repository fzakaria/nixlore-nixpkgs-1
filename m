From: "alikindsys" <alikindsys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etterna: init at 0.74.3
Date: Sat, 15 Mar 2025 18:22:25 +0000
Message-ID: <389089.rc1997199952@nixpkgs.nixlore.dev>
In-Reply-To: <389089.rc1993006906@nixpkgs.nixlore.dev>
References: <389089@nixpkgs.nixlore.dev> <389089.rc1993006906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389089#discussion_r1997199952
X-GitHub-Login: alikindsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    export ETTERNA_ROOT_DIR="\$HOME/.local/share/etterna"
> +    export ETTERNA_ADDITIONAL_ROOT_DIRS="$out/share/etterna"
> +    echo "HOME: \$HOME"
> +    echo "PWD: \$(pwd)"
> +    echo "ETTERNA_ADDITIONAL_ROOT_DIRS: \$ETTERNA_ADDITIONAL_ROOT_DIRS"
> +    exec $out/bin/etterna-unwrapped "\$@"
> +    EOF
> +    chmod +x $out/bin/etterna

I'm not sure about what you mean by "this workaround". Setting that environment variable seem to be intended. I also just checked to see if logging to a file was broken or not and that is true, it is broken.
