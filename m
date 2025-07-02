From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsnet-serve: init at 1.3.2
Date: Wed, 02 Jul 2025 11:38:31 +0000
Message-ID: <421056.rc2179832540@nixpkgs.nixlore.dev>
In-Reply-To: <421056.patch.578ed1916be7@nixpkgs.nixlore.dev>
References: <421056@nixpkgs.nixlore.dev> <421056.patch.578ed1916be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421056#discussion_r2179832540
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsnet-serve/package.nix b/pkgs/by-name/ts/tsnet-serve/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "shayne";
> +    repo = "tsnet-serve";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-4kFh2Gh3XQOVHzZJCvGNE2eacvBGuhiCw+7Rid/fIT4=";
> +    postFetch = ''
> +      cd $out
> +      date --utc --date="@$(git show --format='%ct' HEAD --quiet)" +'%Y-%m-%dT%H:%M:%SZ' > ldflags_buildDate

Git won't work here, cuz you removed `leaveDotGit`
