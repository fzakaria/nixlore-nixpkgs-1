From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zigpy-cli: init at 1.0.4
Date: Tue, 20 Feb 2024 14:55:17 +0000
Message-ID: <289805.rc1495964533@nixpkgs.nixlore.dev>
In-Reply-To: <289805.patch.be797d343bdb@nixpkgs.nixlore.dev>
References: <289805@nixpkgs.nixlore.dev> <289805.patch.be797d343bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289805#discussion_r1495964533
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zigpy-cli/package.nix b/pkgs/by-name/zi/zigpy-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-OxVSEBo+wFEBZnWpmQ4aUZWppCh0oavxlQvwDXiWiG8=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace '"setuptools-git-versioning<2"' "" \
> +      --replace 'dynamic = ["version"]' 'version = "${version}"'

```suggestion
      --replace-fail '"setuptools-git-versioning<2"' "" \
      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
```
