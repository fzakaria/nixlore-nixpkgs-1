From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snapcraft: init at 8.2.0
Date: Thu, 18 Apr 2024 11:47:50 +0000
Message-ID: <305035.rc1570566852@nixpkgs.nixlore.dev>
In-Reply-To: <305035.patch.fe0775e2978a@nixpkgs.nixlore.dev>
References: <305035@nixpkgs.nixlore.dev> <305035.patch.fe0775e2978a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305035#discussion_r1570566852
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snapcraft/package.nix b/pkgs/by-name/sn/snapcraft/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail 'version=determine_version()' 'version="${version}"' \
> +      --replace-fail 'gnupg' 'python-gnupg'
> +
> +    substituteInPlace \
> +      snapcraft/__init__.py \

```suggestion
    substituteInPlace snapcraft/__init__.py \
```
