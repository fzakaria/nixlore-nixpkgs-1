From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Fri, 18 Oct 2024 07:35:19 +0000
Message-ID: <349469.rc1806022039@nixpkgs.nixlore.dev>
In-Reply-To: <349469.rc1806011924@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev> <349469.rc1806011924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#discussion_r1806022039
X-GitHub-Login: kalekseev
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

Mac OS has downloads for each os version, eg. mac-14-arm, mac-15-arm etc, I'm not sure from which archive should we provide webkit in nixpkgs?
