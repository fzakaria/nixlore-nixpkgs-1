From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatzone-desktop: init at 5.2.1
Date: Sun, 28 Jul 2024 20:30:39 +0000
Message-ID: <311654.rc1694319472@nixpkgs.nixlore.dev>
In-Reply-To: <311654.patch.589979573f16@nixpkgs.nixlore.dev>
References: <311654@nixpkgs.nixlore.dev> <311654.patch.589979573f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311654#discussion_r1694319472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatzone-desktop/package.nix b/pkgs/by-name/ch/chatzone-desktop/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    inherit pname version src;
> +  };
> +  appimageContents = appimageTools.extract {
> +    inherit pname version src;
> +  };
> +  icon = runCommand "chatzone-app-icon.png" {} ''
> +    cp ${appimageContents}/app_icon.png $out
> +  '';

If we copy the icon correctly, we also don't need those two and can inline appimage
