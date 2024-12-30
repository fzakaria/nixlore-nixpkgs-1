From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lm4flash: init at 0.1.3
Date: Mon, 30 Dec 2024 16:28:49 +0000
Message-ID: <369386.rc1899658421@nixpkgs.nixlore.dev>
In-Reply-To: <369386.patch.a1210cfcaa12@nixpkgs.nixlore.dev>
References: <369386@nixpkgs.nixlore.dev> <369386.patch.a1210cfcaa12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369386#discussion_r1899658421
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lm/lm4flash/package.nix b/pkgs/by-name/lm/lm4flash/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  version = "0.1.3";
> +  src = fetchFromGitHub {
> +    owner = "utzig";
> +    repo = "lm4tools";
> +    rev = "v${version}";
> +    hash = "sha256-ZjuCH/XjQEgg6KHAvb95/BkAy+C2OdbtBb/i6K30+uo=";
> +  };
> +  sourceRoot = "${src.name}/lm4flash";

Have you considered packaging both `lm4flash` and `lmicdiusb` together?
The `Makefile` in the root directory builds both of those.
If you do this, you should change the `pname` to `lm4tools`.

Other distros seem to package both:
https://repology.org/projects/?search=lm4tools

There is one case where it only packages `lm4flash`
https://repology.org/projects/?search=lm4flash
