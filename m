From: "jasoncrevier" <jasoncrevier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heynote: init at 2.1.3
Date: Fri, 21 Mar 2025 12:57:00 +0000
Message-ID: <391457.rc2007528359@nixpkgs.nixlore.dev>
In-Reply-To: <391457.rc2007252535@nixpkgs.nixlore.dev>
References: <391457@nixpkgs.nixlore.dev> <391457.rc2007252535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391457#discussion_r2007528359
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

Without it, I was getting an error complaining that the source and destination are the same file.

Some searching revealed this workaround as a solution.
