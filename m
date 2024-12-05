From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dirsearch: init at 0.4.3
Date: Thu, 05 Dec 2024 12:32:19 +0000
Message-ID: <350550.rc1871301716@nixpkgs.nixlore.dev>
In-Reply-To: <350550.patch.2367be910aab@nixpkgs.nixlore.dev>
References: <350550@nixpkgs.nixlore.dev> <350550.patch.2367be910aab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350550#discussion_r1871301716
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +  postInstall = ''
> +    dirsearchpath=$out/lib/python${lib.versions.majorMinor python.version}/site-packages/
> +    mkdir -p $dirsearchpath/dirsearch
> +    mv $dirsearchpath/{lib,dirsearch}
> +    cp $src/{dirsearch,__init__}.py $dirsearchpath/dirsearch
> +    cp -r $src/db $dirsearchpath/dirsearch
> +  '';
> +

Please enable tests using `pythonImportsCheck` and `pytestCheckHook`.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
