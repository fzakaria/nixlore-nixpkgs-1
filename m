From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Thu, 14 Nov 2024 19:11:47 +0000
Message-ID: <355785.rc1842763849@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1842010558@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1842010558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1842763849
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault.nix b/nixos/modules/services/web-apps/porn-vault.nix
> @@ -0,0 +1,269 @@
> [...]
> +              izzyPort = 8000;
> +              imagemagick = {
> +                convertPath = "convert";
> +                montagePath = "montage";
> +                identifyPath = "identify";
> +              };
> +            };
> +            import = {

It would certainly make the Nix file itself much smaller so that reviewers and future readers can focus more on the important parts :p (Like right now, the settings themselves are *literally* 150 LoC)

Plus you can always just be fancy and let the user settings act as sort of an overlay over the default settings with `lib.recursiveUpdate`
