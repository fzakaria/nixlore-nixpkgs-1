From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pychess: init at 1.0.5
Date: Wed, 23 Oct 2024 08:46:46 +0000
Message-ID: <344387.rc1812225969@nixpkgs.nixlore.dev>
In-Reply-To: <344387.patch.ca88a5ffe24a@nixpkgs.nixlore.dev>
References: <344387@nixpkgs.nixlore.dev> <344387.patch.ca88a5ffe24a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344387#discussion_r1812225969
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pychess/package.nix b/pkgs/by-name/py/pychess/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    export HOME=$(mktemp -d)
> +    export PYTHONPATH=./lib:$PYTHONPATH
> +    ${python3Packages.python.interpreter} pgn2ecodb.py
> +    ${python3Packages.python.interpreter} create_theme_preview.py
> +  '';
> +
> +  postInstall = ''
> +    cp -r $out/share/pychess/* $out/lib/python*/

Is this needed to be able to execute the app?
