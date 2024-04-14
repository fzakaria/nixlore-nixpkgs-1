From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boxes: 1.3 -> 2.3.0
Date: Sun, 14 Apr 2024 06:40:45 +0000
Message-ID: <303700.rc1564507571@nixpkgs.nixlore.dev>
In-Reply-To: <303700.patch.a07a27df549c@nixpkgs.nixlore.dev>
References: <303700@nixpkgs.nixlore.dev> <303700.patch.a07a27df549c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303700#discussion_r1564507571
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/boxes/default.nix b/pkgs/tools/text/boxes/default.nix
> @@ -1,19 +1,19 @@
> [...]
> -    sha256 = "0b12rsynrmkldlwcb62drk33kk0aqwbj10mq5y5x3hjf626gjwsi";
> +    sha256 = "sha256-/gc/5vDflmEwOtQbtLwRcchyr22rLQcWqs5GrwRxY70=";
>    };
>  
>    # Building instructions:
>    # https://boxes.thomasjensen.com/build.html#building-on-linux--unix
> -  nativeBuildInputs = [ bison flex ];
> +  nativeBuildInputs = [ bison flex libunistring pcre2 ncurses ];

These three you added should be in `buildInputs`?

If you are not sure, you can add `strictDeps = true;` in this package and test again.
