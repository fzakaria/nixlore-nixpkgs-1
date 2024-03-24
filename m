From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csv2md: init at 1.3.0
Date: Sun, 24 Mar 2024 21:47:13 +0000
Message-ID: <298707.rc1536918244@nixpkgs.nixlore.dev>
In-Reply-To: <298707.rc1536912513@nixpkgs.nixlore.dev>
References: <298707@nixpkgs.nixlore.dev> <298707.rc1536912513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298707#discussion_r1536918244
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/csv2md/default.nix b/pkgs/development/python-modules/csv2md/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lzakharov";
> +    repo = "csv2md";
> +    rev = "v${version}";
> +    hash = "sha256-INwZRbyJmyDd5SV7PBdqUc/3FO91upTgaxBfP/Giaw4=";
> +  };
> +
> +  propagatedBuildInputs = [

How about `format = "setuptools";` and removing `propagatedBuildInputs` completely? Seems the cleanest but [manual](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md) doesn't mention it as possibility.
