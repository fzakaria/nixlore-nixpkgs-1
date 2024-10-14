From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.home-assistant-chip-*: build from source
Date: Mon, 14 Oct 2024 09:49:32 +0000
Message-ID: <348149.rc1799103000@nixpkgs.nixlore.dev>
In-Reply-To: <348149.rc1799096678@nixpkgs.nixlore.dev>
References: <348149@nixpkgs.nixlore.dev> <348149.rc1799096678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348149#discussion_r1799103000
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
> @@ -0,0 +1,267 @@
> [...]
> +    click
> +    jinja2
> +    lark
> +    setuptools
> +    stringcase
> +    build
> +    pip-tools
> +    black

So there is a choice to make: 
- either we patch out dependencies which do no break the build. This would make the nix expression larger and even more fragile
- or we accept that there are more dependencies than actually needed, to keep the nix expression smaller.

current PR attempts to patch the least possible, except when dependencies are not in nixpkgs.
