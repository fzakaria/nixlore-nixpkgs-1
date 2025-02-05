From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-discord: init
Date: Wed, 05 Feb 2025 18:24:46 +0000
Message-ID: <355025.rc1943459552@nixpkgs.nixlore.dev>
In-Reply-To: <355025.patch.2a4291f2a1a3@nixpkgs.nixlore.dev>
References: <355025@nixpkgs.nixlore.dev> <355025.patch.2a4291f2a1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355025#discussion_r1943459552
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,467 @@
> [...]
> +    };
> +  };
> +
> +  config = (
> +    lib.mkIf cfg.enable {
> +      assertions = [
> +        {
> +          assertion = cfg.settings.homeserver.domain != "" && cfg.settings.homeserver.address != "";

To also handle when `cfg.settings.homeserver.domain` && `cfg.settings.homeserver.address` are not defined (rather than just empty):

```suggestion
          assertion = cfg.settings.homeserver.domain or "" != "" && cfg.settings.homeserver.address or "" != "";
```
