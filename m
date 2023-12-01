From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgfutils: init at 0.25-unstable-2017-11-27
Date: Fri, 01 Dec 2023 16:11:18 +0000
Message-ID: <271166.rc1412309301@nixpkgs.nixlore.dev>
In-Reply-To: <271166.rc1410544553@nixpkgs.nixlore.dev>
References: <271166@nixpkgs.nixlore.dev> <271166.rc1410544553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271166#discussion_r1412309301
X-GitHub-Login: ggPeti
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

anyway I just realized that even if `convert` was substituted in place, the FONTCONFIG_FILE env var should be set. So unless there's a clean way to do it without makeWrapper, it's sort of a necessity.
