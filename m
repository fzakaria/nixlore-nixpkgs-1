From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailhog: migrate to buildGoModule
Date: Sun, 09 Jun 2024 15:59:40 +0000
Message-ID: <318254.rc1632339790@nixpkgs.nixlore.dev>
In-Reply-To: <318254.rc1632116584@nixpkgs.nixlore.dev>
References: <318254@nixpkgs.nixlore.dev> <318254.rc1632116584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318254#discussion_r1632339790
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailhog/default.nix b/pkgs/servers/mail/mailhog/default.nix
> @@ -1,19 +1,23 @@
> [...]
> -    sha256 = "124216850572r1h0ii7ad6jd1cd5czcvkz7k2jzvjb4pv2kl8p3y";
> +    hash = "sha256-flxEp9iXLLm/FPP8udlnpbHQpGnqxAhgyOIUUJAJgog=";
>    };
>  
> -  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
> +  postPatch = ''
> +    go mod init github.com/mailhog/MailHog
> +  '';

The upstream project doesn't use Go modules. To enable building the project with `buildGoModule`, we initialize a module before the build.
