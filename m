From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pairdrop: init module
Date: Sun, 01 Jun 2025 21:42:43 +0000
Message-ID: <378907.rc2119625464@nixpkgs.nixlore.dev>
In-Reply-To: <378907.rc2119568162@nixpkgs.nixlore.dev>
References: <378907@nixpkgs.nixlore.dev> <378907.rc2119568162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378907#discussion_r2119625464
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pairdrop.nix b/nixos/modules/services/web-apps/pairdrop.nix
> @@ -0,0 +1,154 @@
> [...]
> +          attrsOf (oneOf [
> +            bool
> +            int
> +            str
> +          ]);
> +
> +        options = {
> +          RTC_CONFIG = mkOption {

I took a look at other modules in nixpkgs and both seem to exist. I guess `environment` could be better in case upstream adds an actual config file in the future.
As for RTC_CONFIG, I agree, it makes more sense for it to be a separate thing. And I'll drop the path handling altogether, if someone wants to point it to a file they can simply use `environment.RTC_CONFIG` instead :)
