From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meritous: 1.4 -> 1.5
Date: Mon, 30 Oct 2023 20:31:21 +0000
Message-ID: <264436.rc1376768265@nixpkgs.nixlore.dev>
In-Reply-To: <264436.patch.8afd7447ee04@nixpkgs.nixlore.dev>
References: <264436@nixpkgs.nixlore.dev> <264436.patch.8afd7447ee04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264436#discussion_r1376768265
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meritous/package.nix b/pkgs/by-name/me/meritous/package.nix
> @@ -1,20 +1,21 @@
> [...]
> -    sha256 = "1hrwm65isg5nwzydyd8gvgl3p36sbj09rsn228sppr8g5p9sm10x";
> +    rev = "refs/tags/v${finalAttrs.version}";
> +    hash = "sha256-6KK2anjX+fPsYf4HSOHQ0EQBINqZiVbxo1RmBR6pslg=";
>    };
>  
>    prePatch = ''
>      substituteInPlace Makefile \
> -      --replace "CPPFLAGS +=" "CPPFLAGS += -DSAVES_IN_HOME -DDATADIR=\\\"$out/share/meritous\\\"" \

Note for reviewers: `SAVES_IN_HOME` environment variable has been removed upstream
