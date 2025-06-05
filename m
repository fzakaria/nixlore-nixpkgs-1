From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yascreen: 1.86 -> 2.06
Date: Thu, 05 Jun 2025 04:32:31 +0000
Message-ID: <414129.rc2127922699@nixpkgs.nixlore.dev>
In-Reply-To: <414129.patch.8cf96acfbde5@nixpkgs.nixlore.dev>
References: <414129@nixpkgs.nixlore.dev> <414129.patch.8cf96acfbde5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414129#discussion_r2127922699
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yascreen/package.nix b/pkgs/by-name/ya/yascreen/package.nix
> @@ -3,35 +3,28 @@
> [...]
> -      url = "https://github.com/bbonev/yascreen/commit/a30b8fce66a3db9f1194fede30a48424ed3d696b.patch";
> -      sha256 = "sha256-Bnaf3OVMlqyYMdGsJ6fF3oYsWT01FcjuRzxi6xfbnZg=";
> -    })
> -  ];
> +  makeFlags = [ "PREFIX=$(out)" ];
>  
> -  meta = with lib; {
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/bbonev/yascreen/releases/tag/${finalAttrs.src.tag}";
```
