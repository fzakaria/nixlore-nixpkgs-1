From: "juliuskreutz" <juliuskreutz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Fri, 27 Dec 2024 17:06:04 +0000
Message-ID: <364133.rc1898625780@nixpkgs.nixlore.dev>
In-Reply-To: <364133.rc1898564239@nixpkgs.nixlore.dev>
References: <364133@nixpkgs.nixlore.dev> <364133.rc1898564239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364133#discussion_r1898625780
X-GitHub-Login: juliuskreutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail-desktop/package.nix b/pkgs/by-name/zo/zoho-mail-desktop/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  appimageContents = appimageTools.extract { inherit pname version src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  extraInstallCommands = ''

wrapType2 expects an Appimage as the src, so it can create a binary file out of it (this is automatic). I extract the appimage manually for the .desktop file and icons and install them in the extraInstallCommands. If you wouldn't mind could you review this part again with that in mind :D
