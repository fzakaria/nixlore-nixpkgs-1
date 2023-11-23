From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: update url option defaultText
Date: Thu, 23 Nov 2023 13:02:25 +0000
Message-ID: <269423.rc1403362399@nixpkgs.nixlore.dev>
In-Reply-To: <269423.patch.401e56568738@nixpkgs.nixlore.dev>
References: <269423@nixpkgs.nixlore.dev> <269423.patch.401e56568738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269423#discussion_r1403362399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -230,11 +230,8 @@ in
> [...]
>              "http://localhost";
> -        defaultText = literalExpression ''
> -          if cfg.webserver == "apache" then
> -            "''${if cfg.httpd.virtualHost.addSSL || cfg.httpd.virtualHost.forceSSL || cfg.httpd.virtualHost.onlySSL then "https" else "http"}://''${cfg.httpd.virtualHost.hostName}"
> -          else
> -            "http://localhost";
> +        defaultText = ''
> +          if "mediawiki uses ssl" then "{"https" else "http"}://${cfg.hostName}" else "http://localhost";

```suggestion
          if "mediawiki uses ssl" then "{"https" else "http"}://''${cfg.hostName}" else "http://localhost";
```
