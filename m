From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worldpainter: init at 2.23.2
Date: Fri, 25 Oct 2024 07:15:56 +0000
Message-ID: <323644.rc1816128465@nixpkgs.nixlore.dev>
In-Reply-To: <323644.patch.e14a65219276@nixpkgs.nixlore.dev>
References: <323644@nixpkgs.nixlore.dev> <323644.patch.e14a65219276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323644#discussion_r1816128465
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worldpainter/package.nix b/pkgs/by-name/wo/worldpainter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    echo "Exec=$out/worldpainter" >> $out/share/applications/worldpainter.desktop
> +    echo "Icon=$out/share/pixmaps/worldpainter.png" >> $out/share/applications/worldpainter.desktop
> +  '';
> +
> +  postPatch = ''
> +    sed -i '2s|^|PATH="${jre}/bin":$PATH|' worldpainter
> +    sed -i '2s|^|PATH="${jre}/bin":$PATH|' wpscript
> +  '';

I think it is preferred to use wrapProgram for stuff like this
