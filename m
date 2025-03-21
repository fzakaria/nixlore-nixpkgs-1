From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restic: refactor, use finalAttrs pattern
Date: Fri, 21 Mar 2025 22:06:06 +0000
Message-ID: <391952.rc2008397844@nixpkgs.nixlore.dev>
In-Reply-To: <391952.r2707408647@nixpkgs.nixlore.dev>
References: <391952@nixpkgs.nixlore.dev> <391952.r2707408647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391952#discussion_r2008397844
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/restic/default.nix b/pkgs/tools/backup/restic/default.nix
> @@ -1,35 +1,35 @@
> [...]
>    pname = "restic";
>    version = "0.17.3";
>  
>    src = fetchFromGitHub {
>      owner = "restic";
>      repo = "restic";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
