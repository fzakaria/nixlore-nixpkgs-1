From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Thu, 26 Sep 2024 09:35:07 +0000
Message-ID: <336646.rc1776723482@nixpkgs.nixlore.dev>
In-Reply-To: <336646.patch.05c82673cae3@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev> <336646.patch.05c82673cae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#discussion_r1776723482
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    yaml-cpp
> +    zstd
> +  ];
> +
> +  # Targets InitializeSearchPaths
> +  postPatch = ''
> +    substituteInPlace lib/scopehal/scopehal.cpp \
> +      --replace '"/share/' '"/../share/'

```suggestion
      --replace-fail '"/share/' '"/../share/'
```
