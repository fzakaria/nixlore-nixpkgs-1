From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xxh: 0.8.12 -> 0.8.14
Date: Sun, 23 Mar 2025 10:52:26 +0000
Message-ID: <392025.rc2009076603@nixpkgs.nixlore.dev>
In-Reply-To: <392025.patch.17d865b16366@nixpkgs.nixlore.dev>
References: <392025@nixpkgs.nixlore.dev> <392025.patch.17d865b16366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392025#discussion_r2009076603
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xx/xxh/package.nix b/pkgs/by-name/xx/xxh/package.nix
> @@ -5,21 +5,25 @@
> [...]
>    };
>  
> +  nativeBuildInputs = [
> +    python3.pkgs.setuptools
> +    python3.pkgs.wheel
> +  ];
> +
>    propagatedBuildInputs = [

```suggestion
  build-system = [
    python3.pkgs.setuptools
  ];

  dependencies = [
```
Wheel is not required
