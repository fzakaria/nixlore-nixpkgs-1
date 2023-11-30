From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgfutils: init at 0.25-unstable-2017-11-27
Date: Thu, 30 Nov 2023 13:12:12 +0000
Message-ID: <271166.rc1410653792@nixpkgs.nixlore.dev>
In-Reply-To: <271166.rc1410544553@nixpkgs.nixlore.dev>
References: <271166@nixpkgs.nixlore.dev> <271166.rc1410544553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271166#discussion_r1410653792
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

I'm talking about substituteInPlace, you don't have to change that unless they change the binary name. Obviously a diff patch is unreasonable, especially because you'd have to generate it from a template first.
