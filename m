From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] digiham: 0.6.0 -> 0.6.2, fix build
Date: Wed, 26 Feb 2025 07:53:42 +0000
Message-ID: <384311.rc1971099568@nixpkgs.nixlore.dev>
In-Reply-To: <384311.patch.4088f58a99da@nixpkgs.nixlore.dev>
References: <384311@nixpkgs.nixlore.dev> <384311.patch.4088f58a99da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384311#discussion_r1971099568
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digiham/package.nix b/pkgs/by-name/di/digiham/package.nix
> @@ -7,19 +7,25 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "jketterl";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "sha256-nKNA5xAhM/lyyvFJnajWwY0hwVZhLApbDkXoUYFjlt0=";
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;

```suggestion
    repo = "digiham";
    tag = finalAttrs.version;
```
#277994
