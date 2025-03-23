From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heynote: init at 2.1.3
Date: Sun, 23 Mar 2025 11:31:43 +0000
Message-ID: <391457.rc2009085891@nixpkgs.nixlore.dev>
In-Reply-To: <391457.patch.18bdc742706c@nixpkgs.nixlore.dev>
References: <391457@nixpkgs.nixlore.dev> <391457.patch.18bdc742706c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391457#discussion_r2009085891
X-GitHub-Login: FliegendeWurst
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

```suggestion
    # verify binary is present
    stat $out/bin/heynote
```
