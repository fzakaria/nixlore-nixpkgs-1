From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailhog: migrate to buildGoModule
Date: Sun, 09 Jun 2024 15:58:44 +0000
Message-ID: <318254.rc1632337177@nixpkgs.nixlore.dev>
In-Reply-To: <318254.rc1632116515@nixpkgs.nixlore.dev>
References: <318254@nixpkgs.nixlore.dev> <318254.rc1632116515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318254#discussion_r1632337177
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailhog/default.nix b/pkgs/servers/mail/mailhog/default.nix
> @@ -1,19 +1,23 @@
> [...]
> -  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
> +  postPatch = ''
> +    go mod init github.com/mailhog/MailHog
> +  '';
> +
> +  vendorHash = null;
> +
> +  ldflags = [ "-s" "-X main.version=${version}" ];

>  The -s flag also implies the -w flag

https://tip.golang.org/doc/go1.22#linker
