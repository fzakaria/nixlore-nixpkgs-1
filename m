From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] longhornctl: init at 1.7.2
Date: Thu, 21 Nov 2024 17:51:16 +0000
Message-ID: <357935.rc1852606007@nixpkgs.nixlore.dev>
In-Reply-To: <357935.patch.02cf52264c19@nixpkgs.nixlore.dev>
References: <357935@nixpkgs.nixlore.dev> <357935.patch.02cf52264c19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357935#discussion_r1852606007
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/longhornctl/package.nix b/pkgs/by-name/lo/longhornctl/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildGoModule rec {
> +  pname = "longhornctl";
> +  version = "1.7.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "longhorn";
> +    repo = "cli";
> +    rev = "v${version}";

Prefixing tags with `refs/tags/` is recommended as sometimes it might clash with branch names
```suggestion
    rev = "refs/tags/v${version}";
```
