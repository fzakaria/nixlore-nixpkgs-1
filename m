From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxflat: init at 1.27.1
Date: Mon, 10 Feb 2025 16:44:56 +0000
Message-ID: <375229.rc1949500534@nixpkgs.nixlore.dev>
In-Reply-To: <375229.patch.214f6bd2bb6b@nixpkgs.nixlore.dev>
References: <375229@nixpkgs.nixlore.dev> <375229.patch.214f6bd2bb6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375229#discussion_r1949500534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Lawstorant";
> +    repo = "boxflat";
> +    tag = "v${version}";
> +    hash = "sha256-W+pnoSyTJS+ORb8vHX4QXOxkDskTb7X2cv6WyU3ctGQ=";
> +  };
> +
> +  format = "setuptools";

```suggestion
  version = "1.27.1";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "Lawstorant";
    repo = "boxflat";
    tag = "v${version}";
    hash = "sha256-W+pnoSyTJS+ORb8vHX4QXOxkDskTb7X2cv6WyU3ctGQ=";
  };

  build-system = [ setuptools ];
```
