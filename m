From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/waagent: init module
Date: Sat, 07 Dec 2024 23:39:15 +0000
Message-ID: <362101.rc1874580645@nixpkgs.nixlore.dev>
In-Reply-To: <362101.patch.d07d8a5589f8@nixpkgs.nixlore.dev>
References: <362101@nixpkgs.nixlore.dev> <362101.patch.d07d8a5589f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362101#discussion_r1874580645
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/waagent.nix b/nixos/modules/virtualisation/waagent.nix
> @@ -0,0 +1,364 @@
> [...]
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.settings.HttpProxy.Host == null || cfg.settings.HttpProxy.Port != null;

```suggestion
        assertion = cfg.settings.HttpProxy.Host -> cfg.settings.HttpProxy.Port;
```
A logical implication would be better here
