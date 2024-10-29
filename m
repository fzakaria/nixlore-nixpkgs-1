From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: init at 0.6.2
Date: Tue, 29 Oct 2024 07:42:06 +0000
Message-ID: <345444.rc1820278045@nixpkgs.nixlore.dev>
In-Reply-To: <345444.patch.975f4c45ae5c@nixpkgs.nixlore.dev>
References: <345444@nixpkgs.nixlore.dev> <345444.patch.975f4c45ae5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345444#discussion_r1820278045
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "henrygd";
> +    repo = "beszel";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-zToX6M6JqLnQ5YhHPjb30sijLVEs/H23zjrn6xLDDLM=";
> +    postFetch = ''
> +      ${lib.getExe npm-lockfile-fix} $out/beszel/site/package-lock.json

Is this deterministic (or hash is stable)?
