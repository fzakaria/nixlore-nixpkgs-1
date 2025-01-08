From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiramisu: 2.0-unstable-2023-03-29 -> 2.0.20240610
Date: Wed, 08 Jan 2025 17:56:06 +0000
Message-ID: <371038.rc1907581133@nixpkgs.nixlore.dev>
In-Reply-To: <371038.patch.d36864bd0c03@nixpkgs.nixlore.dev>
References: <371038@nixpkgs.nixlore.dev> <371038.patch.d36864bd0c03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371038#discussion_r1907581133
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tiramisu/package.nix b/pkgs/by-name/ti/tiramisu/package.nix
> @@ -7,16 +7,14 @@
> [...]
> +  version = "2.0.20240610";
>  
>    src = fetchFromGitHub {
>      owner = "Sweets";
> -    repo = "tiramisu";
> -    # FIXME: use the current HEAD commit as upstream has no releases since 2021
> -    rev = "5dddd83abd695bfa15640047a97a08ff0a8d9f9b";
> +    repo = finalAttrs.pname;

Please don't use `pname`, this is considered an antipattern
```suggestion
    repo = "tiramisu";
```
