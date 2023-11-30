From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgfutils: init at 0.25-unstable-2017-11-27
Date: Thu, 30 Nov 2023 15:41:33 +0000
Message-ID: <271166.rc1410861844@nixpkgs.nixlore.dev>
In-Reply-To: <271166.rc1410544553@nixpkgs.nixlore.dev>
References: <271166@nixpkgs.nixlore.dev> <271166.rc1410544553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271166#discussion_r1410861844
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

Considering this as a non-essential detail but happy to continue the conversation. Resolving as to not confuse reviewers.
