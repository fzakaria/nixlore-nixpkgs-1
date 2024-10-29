From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: download browsers for darwin
Date: Tue, 29 Oct 2024 16:01:45 +0000
Message-ID: <349469.rc1821125586@nixpkgs.nixlore.dev>
In-Reply-To: <349469.patch.aeba1dd05ab1@nixpkgs.nixlore.dev>
References: <349469@nixpkgs.nixlore.dev> <349469.patch.aeba1dd05ab1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349469#discussion_r1821125586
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

Love having this removed soon, but I think we should keep the impure builder available behind a flag for one release or so.

The reason is that we don't really have enough real-world testing for users on different darwin setups and we don't want to break working workflows if not needed. I don't think it's needed here and defaulting to your new approach while allowing opt-in to the old one would be perfect :)


Might as well call bin/playwright instead of cli.js
