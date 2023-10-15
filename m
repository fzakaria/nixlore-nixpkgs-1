From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init at 1.3.0
Date: Sun, 15 Oct 2023 03:56:41 +0000
Message-ID: <261103.rc1359752777@nixpkgs.nixlore.dev>
In-Reply-To: <261103.patch.1d6f7bfae983@nixpkgs.nixlore.dev>
References: <261103@nixpkgs.nixlore.dev> <261103.patch.1d6f7bfae983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261103#discussion_r1359752777
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    install -Dm444 utils/desktop/lvim.desktop -t $out/share/applications
> +
> +    wrapProgram $out/bin/lvim --prefix PATH : ${ lib.makeBinPath finalAttrs.buildInputs }
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = lib.optionalString nvimAlias ''

It can be in the installPhase.
