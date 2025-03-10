From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] noi: init at 0.4.0
Date: Mon, 10 Mar 2025 08:52:38 +0000
Message-ID: <368250.rc1986851095@nixpkgs.nixlore.dev>
In-Reply-To: <368250.patch.63627834cb41@nixpkgs.nixlore.dev>
References: <368250@nixpkgs.nixlore.dev> <368250.patch.63627834cb41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368250#discussion_r1986851095
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noi/package.nix b/pkgs/by-name/no/noi/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    inherit pname version src;
> +  };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +  extraInstallCommands = ''
> +    mkdir -p $out/share/applications
> +    cat > $out/share/applications/noi.desktop <<EOL

Please use `makeDesktopItem`
