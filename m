From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbvisualizer: init at 24.2.4
Date: Tue, 03 Dec 2024 14:14:07 +0000
Message-ID: <344225.rc1867799952@nixpkgs.nixlore.dev>
In-Reply-To: <344225.rc1852972920@nixpkgs.nixlore.dev>
References: <344225@nixpkgs.nixlore.dev> <344225.rc1852972920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344225#discussion_r1867799952
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbvisualizer/package.nix b/pkgs/by-name/db/dbvisualizer/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    cp -a . $out
> +
> +    mkdir -p $out/share/icons/hicolor/128x128/apps
> +    ln -s $out/resources/images/tool/dbvis-icon128x128.png \
> +      $out/share/icons/hicolor/128x128/apps/dbvisualizer.png
> +
> +    ln -s $out/dbvis $out/bin/
> +    wrapProgram $out/bin/dbvis --set INSTALL4J_JAVA_HOME ${temurin-jre-bin-17}

It's not blocking, just a question — though thinking more about it I think moving makes more sense
