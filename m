From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.manimgl: 1.7.2
Date: Sat, 15 Mar 2025 20:45:56 +0000
Message-ID: <389779.rc1997315955@nixpkgs.nixlore.dev>
In-Reply-To: <389779.patch.62eb900676cd@nixpkgs.nixlore.dev>
References: <389779@nixpkgs.nixlore.dev> <389779.patch.62eb900676cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389779#discussion_r1997315955
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimgl/default.nix b/pkgs/development/python-modules/manimgl/default.nix
> @@ -0,0 +1,257 @@
> [...]
> +  pytest-xdist,
> +  pytestCheckHook,
> +  versionCheckHook,
> +}:
> +
> +let
> +  # This is a list of all LaTeX packages used by manimgl according to manimlib/tex_templates.yml
> +  manim-tinytex = texliveInfraOnly.withPackages (

This looks like something that is painful to manually maintain - both in terms of adding new LaTeX packages but also removing those no longer in use. Any chance a quick shell script could be created to generate this for us in a separate file that we then source from here?
