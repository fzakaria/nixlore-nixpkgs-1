From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autobrr: init at 1.57.0
Date: Sun, 08 Dec 2024 09:52:03 +0000
Message-ID: <287593.rc1874726363@nixpkgs.nixlore.dev>
In-Reply-To: <287593.patch.468bfcc48610@nixpkgs.nixlore.dev>
References: <287593@nixpkgs.nixlore.dev> <287593.patch.468bfcc48610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287593#discussion_r1874726363
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autobrr.nix b/nixos/modules/services/misc/autobrr.nix
> @@ -0,0 +1,85 @@
> [...]
> +      package = lib.mkPackageOption pkgs "autobrr" { };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = !builtins.hasAttr "sessionSecret" cfg.settings;

Nit:

```suggestion
        assertion = !(cfg.settings ? sessionSecret);
```
