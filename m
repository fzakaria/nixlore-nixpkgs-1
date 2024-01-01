From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: package from source
Date: Mon, 01 Jan 2024 17:12:30 +0000
Message-ID: <261139.rc1439060688@nixpkgs.nixlore.dev>
In-Reply-To: <261139.rc1438791477@nixpkgs.nixlore.dev>
References: <261139@nixpkgs.nixlore.dev> <261139.rc1438791477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261139#discussion_r1439060688
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/bruno/package.nix b/pkgs/by-name/br/bruno/package.nix
> @@ -1,61 +1,127 @@
> [...]
> +    owner = "usebruno";
> +    repo = "bruno";
> +    rev = "v${version}";
> +    hash = "sha256-GgXnsPEUurPHrijf966x5ldp+1lDrgS1iBinU+EkdYU=b";
> +
> +    postFetch = ''
> +      ${lib.getExe npm-lockfile-fix} $out/package-lock.json
> +    '';

We will still depend on npm to generate the node_modules to build the package. BTW for end users this bundle will be cached.
