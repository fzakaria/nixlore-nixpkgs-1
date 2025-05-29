From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Thu, 29 May 2025 02:48:37 +0000
Message-ID: <404045.rc2113071529@nixpkgs.nixlore.dev>
In-Reply-To: <404045.rc2105780204@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.rc2105780204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2113071529
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/default.nix b/pkgs/games/anki/addons/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +      ln -s $PWD/user_files $temp/local-audio-yomichan
> +
> +      PYTHONPATH=$temp \
> +      WO_ANKI=1 \
> +      XDG_DATA_HOME=$temp \
> +      ${lib.getExe python3} -c \
> +        "from plugin import db_utils; \
> +         db_utils.init_db()"

This add-on requires user files for its functionality.
