From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfbview: init at 0.6.0
Date: Fri, 19 Sep 2025 13:40:34 +0000
Message-ID: <416645.rc2362934515@nixpkgs.nixlore.dev>
In-Reply-To: <416645.patch.7932f8092de5@nixpkgs.nixlore.dev>
References: <416645@nixpkgs.nixlore.dev> <416645.patch.7932f8092de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416645#discussion_r2362934515
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jf/jfbview/package.nix b/pkgs/by-name/jf/jfbview/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  version = "0.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jichu4n";
> +    repo = "jfbview";
> +    tag = finalAttrs.version;
> +    hash = "sha256-ASgKXk5iVqKsBc1uzakHs5ojUb6AptGm9LxNyFcDngc=";
> +    fetchSubmodules = true;

Nit:
```suggestion
    fetchSubmodules = true;
    hash = "sha256-ASgKXk5iVqKsBc1uzakHs5ojUb6AptGm9LxNyFcDngc=";
```
As `fetchSubmodules` impacts the hash value, I would recommend putting it above. It makes it more obvious.
