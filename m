From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelle: 1.2.3 --> 1.3.2
Date: Mon, 02 Dec 2024 01:37:46 +0000
Message-ID: <358571.rc1865107312@nixpkgs.nixlore.dev>
In-Reply-To: <358571.rc1863987896@nixpkgs.nixlore.dev>
References: <358571@nixpkgs.nixlore.dev> <358571.rc1863987896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358571#discussion_r1865107312
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labelle/package.nix b/pkgs/by-name/la/labelle/package.nix
> @@ -8,25 +8,27 @@
> [...]
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-nGWffQAXlnKiWBUnSo/IKGdWsLdwLr9N4jAURcVGfj8=";
> +    hash = "sha256-+aRq+zwnoHy+kXerFCw1b46OHmWDDpyOiBRu4IvYAQg=";
>    };
> 
>    postPatch = ''
>      sed -i 's/hatch-vcs >=0.3.0,<0.4/hatch-vcs >=0.3.0/' pyproject.toml
> +    sed -i 's/Pillow>=8.1.2,<11/Pillow>=8.1.2/' pyproject.toml

ah, this would require https://github.com/NixOS/nixpkgs/pull/331315

Please use `substituteInPlace pyproject.toml --replace-fail ...` instead
