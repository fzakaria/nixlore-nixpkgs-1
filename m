From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ignite-cli: init at 28.1.0
Date: Mon, 25 Dec 2023 21:07:03 +0000
Message-ID: <276666.rc1436153666@nixpkgs.nixlore.dev>
In-Reply-To: <276666.patch.2f3dee349280@nixpkgs.nixlore.dev>
References: <276666@nixpkgs.nixlore.dev> <276666.patch.2f3dee349280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276666#discussion_r1436153666
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/ignite-cli/package.nix b/pkgs/by-name/ig/ignite-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  allowGoReference = true;
> +
> +  # Required for commands like `ignite version`, `ignite network` and others
> +  postFixup = ''
> +    wrapProgram $out/bin/ignite --prefix PATH : ${lib.makeBinPath [ go buf ]}
> +  '';
> +
> +  meta = with lib; {

Please add the meta.mainProgram tag (:
