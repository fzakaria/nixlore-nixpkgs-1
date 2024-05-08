From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astro-language-server: init at 2.10.0
Date: Wed, 08 May 2024 07:13:44 +0000
Message-ID: <309100.rc1593505007@nixpkgs.nixlore.dev>
In-Reply-To: <309100.rc1593486063@nixpkgs.nixlore.dev>
References: <309100@nixpkgs.nixlore.dev> <309100.rc1593486063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309100#discussion_r1593505007
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astro-language-server/package.nix b/pkgs/by-name/as/astro-language-server/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +    # https://github.com/NixOS/nixpkgs/blob/de80f1eeac3152c5bbfb1f8891b6414d526bfc54/pkgs/by-name/po/pot/package.nix#L54
> +    installPhase = ''
> +      export HOME=$(mktemp -d)
> +      pnpm config set store-dir $out
> +      # use --ignore-script and --no-optional to avoid downloading binaries
> +      # use --frozen-lockfile to avoid checking git deps
> +      pnpm install --frozen-lockfile --no-optional --ignore-script

Edited this in and fixed the hash. Thanks for catching this!

Also edited in some other changes from #290715, but still doesn't resolve the build issue.
