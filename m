From: "brandishcode" <brandishcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: use unstable version instead of 1.9.4 (broken build)
Date: Sun, 25 May 2025 13:47:42 +0000
Message-ID: <410796.rc2106207721@nixpkgs.nixlore.dev>
In-Reply-To: <410796.rc2106203276@nixpkgs.nixlore.dev>
References: <410796@nixpkgs.nixlore.dev> <410796.rc2106203276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410796#discussion_r2106207721
X-GitHub-Login: brandishcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ranger/package.nix b/pkgs/by-name/ra/ranger/package.nix
> @@ -1,72 +1,68 @@
> [...]
> -    tag = "v${version}";
> -    hash = "sha256-9ehxMXwQj7oVhlotTc3mzCKCkoMSbB9cliPg/NMEoWM=";
> -  };
> +  src = if rangerGit then
> +    (fetchGit {
> +      url = "https://github.com/ranger/ranger";
> +      rev = "b00f923911090204139c9e19ba42e9d80aa0889f";
> +    })

changed this to use `fetchFromGitHub`.
