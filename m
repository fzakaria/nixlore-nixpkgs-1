From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendataeditor: init at 1.0.0
Date: Sun, 17 Nov 2024 16:27:17 +0000
Message-ID: <323575.rc1845516205@nixpkgs.nixlore.dev>
In-Reply-To: <323575.patch.da8be0559089@nixpkgs.nixlore.dev>
References: <323575@nixpkgs.nixlore.dev> <323575.patch.da8be0559089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323575#discussion_r1845516205
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/open-data-editor/package.nix b/pkgs/by-name/op/open-data-editor/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    extraPkgs = pkgs: [ pkgs.libxcrypt-legacy ];
> +
> +    extraInstallCommands = ''
> +      mkdir -p $out/share/${pname}
> +
> +      cp -a ${appimageContents}/{locales,resources} $out/share/${pname}
> +      cp -a ${appimageContents}/usr/share/icons $out/share/
> +      install -Dm 444 ${appimageContents}/${pname}.desktop -t $out/share/applications

You need to replace AppRun by meta.mainProgram in the .desktop file.
