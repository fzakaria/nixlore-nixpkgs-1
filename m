From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sun, 07 Jul 2024 20:37:18 +0000
Message-ID: <272380.rc1667760150@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r2161918933@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r2161918933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1667760150
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/gradle/update-deps.nix b/pkgs/build-support/gradle/update-deps.nix
> @@ -0,0 +1,140 @@
> [...]
> +      # if this is an absolute path, just use that path
> +      else if lib.hasPrefix "/" (toString depsPath)
> +      then toString depsPath
> +      # otherwise, use a path relative to the package
> +      else "${dirOf pkg.meta.position}/${depsPath}"
> +    }"
> +
> +    pushd "$(${coreutils}/bin/mktemp -d)" >/dev/null

Same here.
