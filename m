From: "jasoncrevier" <jasoncrevier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heynote: init at 2.1.3
Date: Mon, 24 Mar 2025 21:25:08 +0000
Message-ID: <391457.rc2010947771@nixpkgs.nixlore.dev>
In-Reply-To: <391457.rc2009085891@nixpkgs.nixlore.dev>
References: <391457@nixpkgs.nixlore.dev> <391457.rc2009085891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391457#discussion_r2010947771
X-GitHub-Login: jasoncrevier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heynote/package.nix b/pkgs/by-name/he/heynote/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/pixmaps $out/share/licenses/heynote
> +    cp ${appimageContents}/heynote.png $out/share/pixmaps/
> +    cp ${appimageContents}/heynote.desktop $out
> +    cp ${appimageContents}/LICENSE.heynote.txt $out/share/licenses/heynote/LICENSE
> +    mv $out/bin/${pname} $out/bin/heynote-temp
> +    mv $out/bin/heynote-temp $out/bin/heynote

With this change I get the error: `cp: cannot stat '/nix/store/s1xsf1cvy298sdgd4m1ma6bnnhl6mk6p-heynote-2.1.3-extracted/LICENSE.heynote.txt': No such file or directory`
