From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: disable test_black due to Black version conflict
Date: Sun, 23 Mar 2025 21:41:44 +0000
Message-ID: <392516.rc2009264258@nixpkgs.nixlore.dev>
In-Reply-To: <392516.patch.f2bb565322a9@nixpkgs.nixlore.dev>
References: <392516@nixpkgs.nixlore.dev> <392516.patch.f2bb565322a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392516#discussion_r2009264258
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
> @@ -51,6 +51,10 @@ let
>            --replace-fail /usr/bin /dev
>        '';
>  
> +    pytestFlagsArray = [

Can we put this in `disabledTests`?  It'll have to use the test name on its own (`test_black`).
