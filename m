From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualgl: fix library paths that were preventing it from working
Date: Sun, 02 Mar 2025 20:25:51 +0000
Message-ID: <385418.rc1976708748@nixpkgs.nixlore.dev>
In-Reply-To: <385418.patch.e0bfd0e3d286@nixpkgs.nixlore.dev>
References: <385418@nixpkgs.nixlore.dev> <385418.patch.e0bfd0e3d286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385418#discussion_r1976708748
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/virtualgl/default.nix b/pkgs/tools/X11/virtualgl/default.nix
> @@ -3,20 +3,37 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
>  
>    buildCommand =
>      ''
>        mkdir -p $out/bin
>        for i in ${virtualglLib}/bin/* ${virtualglLib}/bin/.vglrun*; do
>          ln -s "$i" $out/bin
> +

Why add blank line here?
