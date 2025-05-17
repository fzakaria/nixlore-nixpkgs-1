From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexpro: init at 1.2
Date: Sat, 17 May 2025 14:42:43 +0000
Message-ID: <407653.rc2094140225@nixpkgs.nixlore.dev>
In-Reply-To: <407653.r2848301102@nixpkgs.nixlore.dev>
References: <407653@nixpkgs.nixlore.dev> <407653.r2848301102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407653#discussion_r2094140225
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/readexpro/default.nix b/pkgs/data/fonts/readexpro/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "readexpro";
> +  version = "1.2";
> +
> +  src = fetchgit {
> +    url = "https://github.com/ThomasJockin/readexpro.git";

We usually prefer using `fetchFromGitHub` for Git repositories hosted on GitHub, since we can download the entire repo as a tarball instead of needing to use `git clone` (which is much slower). Are the extra files in the repo so big that it's worth to use a sparse checkout here?
