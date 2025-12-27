From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add logging related options
Date: Sat, 27 Dec 2025 23:40:21 +0000
Message-ID: <332935.rc2649382479@nixpkgs.nixlore.dev>
In-Reply-To: <332935.patch.cbcc071f1c53@nixpkgs.nixlore.dev>
References: <332935@nixpkgs.nixlore.dev> <332935.patch.cbcc071f1c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332935#discussion_r2649382479
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -113,26 +113,37 @@ let
>      }
>      ++ cfg.extraModules;
>  
> -  loggingConf = (
> -    if cfg.logFormat != "none" then
> +  loggingFormatConf = (
> +    if

not a blocker: would be less confusing if the `logFormat = "none"` case was handled here along with everything else.
