From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Wed, 23 Oct 2024 10:55:24 +0000
Message-ID: <349469.rc1812483501@nixpkgs.nixlore.dev>
In-Reply-To: <349469.patch.aeba1dd05ab1@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev> <349469.patch.aeba1dd05ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#discussion_r1812483501
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -161,13 +161,13 @@ let
> [...]
> +          x86_64-linux = browsers { };
> +          aarch64-linux = browsers { };
> +          x86_64-darwin = browsers { };
> +          aarch64-darwin = browsers { };
>          }
>          .${system} or throwSystem;
> -      browsers-chromium = browsers-linux { };
> +      browsers-chromium = browsers { };

should we change this?
```suggestion
      browsers-chromium = browsers { 
        withWebkit = false;
        withFirefox = false;
      };
```
