From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fontbakery: fix build failures
Date: Sun, 31 Mar 2024 03:12:53 +0000
Message-ID: <300400.rc1545530530@nixpkgs.nixlore.dev>
In-Reply-To: <300400.patch.879ba19a87e8@nixpkgs.nixlore.dev>
References: <300400@nixpkgs.nixlore.dev> <300400.patch.879ba19a87e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300400#discussion_r1545530530
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gfsubsets/default.nix b/pkgs/development/python-modules/gfsubsets/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, setuptools-scm
> +, youseedee
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "gfsubsets";
> +  version = "2024.2.5";
> +  gitTag = "v2024.02.05";

If you want to leak this into the environment, change it to

```suggestion
  env.gitTag = "v2024.02.05";
```

Otherwise, I don't see any usage, please remove it.
