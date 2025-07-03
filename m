From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsnet-serve: init at 1.3.2
Date: Thu, 03 Jul 2025 04:13:07 +0000
Message-ID: <421056.rc2181626205@nixpkgs.nixlore.dev>
In-Reply-To: <421056.patch.578ed1916be7@nixpkgs.nixlore.dev>
References: <421056@nixpkgs.nixlore.dev> <421056.patch.578ed1916be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421056#discussion_r2181626205
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tsnet-serve/package.nix b/pkgs/by-name/ts/tsnet-serve/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "shayne";
> +    repo = "tsnet-serve";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-4kFh2Gh3XQOVHzZJCvGNE2eacvBGuhiCw+7Rid/fIT4=";
> +    leaveDotGit = true;
> +    nativeBuildInputs = [ gitMinimal ];

Anyway, i got a bit overcautious: git is already present in the fetcher
```suggestion
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/default.nix#L114
