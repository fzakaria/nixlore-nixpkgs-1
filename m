From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Fri, 18 Oct 2024 07:27:47 +0000
Message-ID: <349469.rc1806011924@nixpkgs.nixlore.dev>
In-Reply-To: <349469.patch.aeba1dd05ab1@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev> <349469.patch.aeba1dd05ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#discussion_r1806011924
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -161,13 +161,13 @@ let
> [...]
>          {
> -          x86_64-linux = browsers-linux { };
> -          aarch64-linux = browsers-linux { };
> -          x86_64-darwin = browsers-mac;
> -          aarch64-darwin = browsers-mac;
> +          x86_64-linux = browsers { };
> +          aarch64-linux = browsers { };
> +          x86_64-darwin = browsers { withWebkit = false; };

Is there something blocking webkit on darwin? If so, we should probably document that at least in a comment or so. Otherwise: lets enable it ;)
