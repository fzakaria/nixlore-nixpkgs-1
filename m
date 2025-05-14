From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capacities: init at 1.48.7
Date: Wed, 14 May 2025 11:29:30 +0000
Message-ID: <360002.rc2088719791@nixpkgs.nixlore.dev>
In-Reply-To: <360002.patch.fb45fb279970@nixpkgs.nixlore.dev>
References: <360002@nixpkgs.nixlore.dev> <360002.patch.fb45fb279970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360002#discussion_r2088719791
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    if [ ! -f ${appimageContents}/capacities.desktop ]; then
> +      echo "Error: Missing .desktop file in ${appimageContents}"
> +      exit 1
> +    else
> +      # Install and modify the desktop file
> +      install -m 444 -D ${appimageContents}/capacities.desktop $out/share/applications/${pname}.desktop
> +      substituteInPlace $out/share/applications/${pname}.desktop \
> +        --replace 'Exec=capacities' 'Exec=${pname}'

`--replace` should be `--replace-fail`
