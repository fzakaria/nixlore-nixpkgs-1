From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: package from source
Date: Mon, 01 Jan 2024 16:52:11 +0000
Message-ID: <261139.rc1439058152@nixpkgs.nixlore.dev>
In-Reply-To: <261139.rc1438791477@nixpkgs.nixlore.dev>
References: <261139@nixpkgs.nixlore.dev> <261139.rc1438791477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261139#discussion_r1439058152
X-GitHub-Login: SuperSandro2000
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

> As the lock fix is reproducible it's fine.

but we now depend on npmjs.com working to be able to fetch the src, right? If someone has a copy of the archive but the service is no longer available or some download is yanked, then the FOD cannot be produced anymore. A patch file shouldn't have that problem.
