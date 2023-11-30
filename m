From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgfutils: init at 0.25-unstable-2017-11-27
Date: Thu, 30 Nov 2023 18:17:53 +0000
Message-ID: <271166.rc1411097285@nixpkgs.nixlore.dev>
In-Reply-To: <271166.rc1410544553@nixpkgs.nixlore.dev>
References: <271166@nixpkgs.nixlore.dev> <271166.rc1410544553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271166#discussion_r1411097285
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sgfutils/default.nix b/pkgs/games/sgfutils/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      sgfcheck sgfdb sgfdbinfo sgfcharset sgfcmp sgfx \
> +      ngf2sgf nip2sgf nk2sgf gib2sgf sgftopng ugi2sgf \
> +      $out/bin
> +  '';
> +  postFixup = ''
> +    wrapProgram $out/bin/sgftopng \
> +      --set PATH ${lib.makeBinPath [ imagemagick ]} \
> +      --set-default FONTCONFIG_FILE ${ makeFontsConf { fontDirectories = []; } }

I suppose so, I just think that's generally preferable over the env leakage and messed up argv[0] caused by wrappers, which can both cause issues in other packages down the line. The Qt wrapper has bitten me just a few days ago by Konsole's (or something else?) setting QT_PLUGIN_PATH which caused me to miss some dependencies of something I was packaging because they were already in the inherited environment, and I only caught it because I tested the package on my Mac afterwards.

Though tbf in reality both are unlikely to cause a big problem here other than an ugly name in the help output (if even) and the process list.
