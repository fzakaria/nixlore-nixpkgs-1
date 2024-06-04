From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hterm: init at 0.8.9
Date: Tue, 04 Jun 2024 12:57:40 +0000
Message-ID: <315966.rc1625959083@nixpkgs.nixlore.dev>
In-Reply-To: <315966.rc1625234471@nixpkgs.nixlore.dev>
References: <315966@nixpkgs.nixlore.dev> <315966.rc1625234471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315966#discussion_r1625959083
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/hterm/package.nix b/pkgs/by-name/ht/hterm/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -m755 -D hterm $out/bin/hterm
> +    install -m644 -D desktop/hterm.png $out/share/pixmaps/hterm.png
> +    runHook postInstall
> +  '';
> +
> +  desktopItems = [ "desktop/hterm.desktop" ];

Thanks for the suggestion, I adjusted it to install the desktop file manually.

However I am wondering why I should not use the copyDesktopItems hook, that was made for the purpose of installing desktop files with the correct permissions to the correct location.
