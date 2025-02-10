From: "TGRCdev" <TGRCdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add CAPTCHA support
Date: Mon, 10 Feb 2025 17:59:08 +0000
Message-ID: <380847.rc1949631003@nixpkgs.nixlore.dev>
In-Reply-To: <380847.rc1949536442@nixpkgs.nixlore.dev>
References: <380847@nixpkgs.nixlore.dev> <380847.rc1949536442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380847#discussion_r1949631003
X-GitHub-Login: TGRCdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -163,6 +163,58 @@ in
> [...]
> +          default = false;
> +          example = true;
> +          description = "Displays a CAPTCHA challenge whenever a user logs in.";
> +        };
> +
> +        requireForExternalRegistration = mkOption {
> +          type = types.bool;
> +          default = false;

Yes, this value follows the default value for `REQUIRE_EXTERNAL_REGISTRATION_CAPTCHA`. Any non-`nullOr` value follows Gitea's configuration defaults: https://docs.gitea.com/next/administration/config-cheat-sheet#service-service
