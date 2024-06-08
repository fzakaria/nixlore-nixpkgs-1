From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailhog: migrate to buildGoModule
Date: Sat, 08 Jun 2024 21:45:50 +0000
Message-ID: <318254.rc1632116515@nixpkgs.nixlore.dev>
In-Reply-To: <318254.patch.b421d4fd5a9e@nixpkgs.nixlore.dev>
References: <318254@nixpkgs.nixlore.dev> <318254.patch.b421d4fd5a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318254#discussion_r1632116515
X-GitHub-Login: drupol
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

No more `-w` flag ?
