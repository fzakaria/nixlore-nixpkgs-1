From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] restinio: fix build
Date: Sun, 02 Feb 2025 15:13:47 +0000
Message-ID: <375955.rc1938514342@nixpkgs.nixlore.dev>
In-Reply-To: <375955.rc1938499995@nixpkgs.nixlore.dev>
References: <375955@nixpkgs.nixlore.dev> <375955.rc1938499995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375955#discussion_r1938514342
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restinio/package.nix b/pkgs/by-name/re/restinio/package.nix
> @@ -30,6 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> +  # https://www.github.com/Stiffstream/restinio/issues/230
> +  # > string sub-command JSON failed parsing json string: * Line 1, Column 1
> +  # > Syntax error: value, object or array expected.
> +  postPatch = ''
> +    substituteInPlace dev/test/CMakeLists.txt --replace-fail \
> +      "add_subdirectory(metaprogramming)" ""

Thanks! Applied the suggestion. For future reference: is this a formatting convention I'm unaware of? 

I guess it's useful to make diffs cleaner and reduce merge conflicts in case more substitutions are added.
