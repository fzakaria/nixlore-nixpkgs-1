From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Mon, 04 Nov 2024 10:55:47 +0000
Message-ID: <349469.rc1827545486@nixpkgs.nixlore.dev>
In-Reply-To: <349469.rc1821125586@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev> <349469.rc1821125586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#discussion_r1827545486
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -196,28 +192,7 @@ let
>      };
>    });
>  
> -  browsers-mac = stdenv.mkDerivation {

Thought about this and agree. I think removing this now is reasonable as users could still just call `playwright install` outside the sandbox, and we don't even set `PLAYWRIGHT_BROWSERS_PATH` yet.
