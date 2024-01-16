From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sphinx-multitoc-numbering: refactor
Date: Tue, 16 Jan 2024 20:53:47 +0000
Message-ID: <281343.rc1454022269@nixpkgs.nixlore.dev>
In-Reply-To: <281343.patch.c6cf6e5f3885@nixpkgs.nixlore.dev>
References: <281343@nixpkgs.nixlore.dev> <281343.patch.c6cf6e5f3885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281343#discussion_r1454022269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-multitoc-numbering/default.nix b/pkgs/development/python-modules/sphinx-multitoc-numbering/default.nix
> @@ -2,25 +2,38 @@
> [...]
>  
> -  propagatedBuildInputs = [ sphinx ];
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  propagatedBuildInputs = [
> +    sphinx

I think this is a general note but if we propagate sphinx, it could become pretty hard to overwrite it. Maybe we need to do something similar like we already do with pytest plugins and only putting pytest in buildInputs. Or are we already doing that?
