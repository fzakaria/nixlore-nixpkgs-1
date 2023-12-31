From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruno: package from source
Date: Sun, 31 Dec 2023 03:55:55 +0000
Message-ID: <261139.rc1438803301@nixpkgs.nixlore.dev>
In-Reply-To: <261139.rc1438791477@nixpkgs.nixlore.dev>
References: <261139@nixpkgs.nixlore.dev> <261139.rc1438791477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261139#discussion_r1438803301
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

Build complains about inconsistencies in package-lock.json.

That way the bump script already fixes the lock and updates the hash. As the lock fix is reproducible it's fine.

fetchFromGitHub doesn't have a patchPhase tho
