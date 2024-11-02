From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Sat, 02 Nov 2024 09:15:46 +0000
Message-ID: <267064.rc1826532073@nixpkgs.nixlore.dev>
In-Reply-To: <267064.rc1826528504@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.rc1826528504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1826532073
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox/genassets.patch b/pkgs/by-name/bi/bitbox/genassets.patch
> @@ -0,0 +1,26 @@
> [...]
> +--- a/frontends/qt/genassets.sh
> ++++ b/frontends/qt/genassets.sh
> +@@ -20,7 +20,7 @@ if [ ! -d ../web/build ]; then
> + fi
> +
> + echo '<!DOCTYPE RCC><RCC version="1.0"><qresource>' > assets.qrc
> +-/usr/bin/find ../web/build/ -maxdepth 3 -type f | sed -e "s|../web/build/||" | awk '{ print "<file alias=\"" $1 "\">../web/build/" $1 "</file>" '} >> assets.qrc
> ++find ../web/build/ -maxdepth 3 -type f | sort | sed -e "s|../web/build/||" | awk '{ print "<file alias=\"" $1 "\">../web/build/" $1 "</file>" '} >> assets.qrc

`sort` is needed to make build reproducible.
