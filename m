From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipeline: init at 1.15.0
Date: Tue, 30 Jul 2024 11:17:05 +0000
Message-ID: <331039.rc1696786864@nixpkgs.nixlore.dev>
In-Reply-To: <331039.rc1696781924@nixpkgs.nixlore.dev>
References: <331039@nixpkgs.nixlore.dev> <331039.rc1696781924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331039#discussion_r1696786864
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipeline/package.nix b/pkgs/by-name/pi/pipeline/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    gtk4
> +    libadwaita
> +    openssl
> +    pango
> +  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
> +
> +  postInstall = ''
> +    mkdir -p $out/bin

The output's binary name is different from the mainProgram so i symlinked to match the pname. But you are right that can be done wihtout creating the directory.
