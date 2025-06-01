From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pairdrop: init module
Date: Sun, 01 Jun 2025 20:32:44 +0000
Message-ID: <378907.rc2119568162@nixpkgs.nixlore.dev>
In-Reply-To: <378907.patch.3017b2746c42@nixpkgs.nixlore.dev>
References: <378907@nixpkgs.nixlore.dev> <378907.patch.3017b2746c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378907#discussion_r2119568162
X-GitHub-Login: pluiedev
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

I do wonder if this would make more sense as a top-level option instead of one inside `settings`, like `port`. Also, this is not *technically* "settings" in the RFC 42 sense IMO - maybe `environment` would work better?
