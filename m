From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Tue, 26 Nov 2024 09:05:14 +0000
Message-ID: <357830.rc1858086214@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1857135022@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1857135022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1858086214
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,281 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = !lib.hasAttr "username" cfg.settings.smtp;

Out of curiosity, don't you think it's a better practice to not store usernames in cleartext?

> we do this nowhere else in nixpkgs

Doesn't mean we shouldn't innovate and improve the status quo ;)
