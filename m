From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 1.8.2 -> 2.0.0
Date: Thu, 09 Nov 2023 14:48:24 +0000
Message-ID: <266262.rc1388114778@nixpkgs.nixlore.dev>
In-Reply-To: <266262.patch.f30fdf2d9018@nixpkgs.nixlore.dev>
References: <266262@nixpkgs.nixlore.dev> <266262.patch.f30fdf2d9018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266262#discussion_r1388114778
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apx/default.nix b/pkgs/tools/package-management/apx/default.nix
> @@ -30,25 +30,24 @@ buildGoModule rec {
> [...]
> +      "storageDriver": "btrfs"
>      }
>      EOF
> 
> -    wrapProgram $out/bin/apx --prefix PATH : ${lib.makeBinPath [ docker distrobox ]}
> -
> -    installManPage man/de/man1/apx.1 man/es/man1/apx.1 man/fr/man1/apx.1 man/it/man1/apx.1 man/man1/apx.1 man/nl/man1/apx.1 man/pl/man1/apx.1 man/pt/man1/apx.1 man/pt_BR/man1/apx.1 man/ro/man1/apx.1 man/ru/man1/apx.1 man/sv/man1/apx.1 man/tr/man1/apx.1
> +    wrapProgram $out/bin/apx --prefix PATH : ${lib.makeBinPath [ podman distrobox ]}

There is no need to wrap it with distrobox, since it's path is already hardcoded in the config file.
