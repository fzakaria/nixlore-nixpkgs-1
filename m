From: "bbenno" <bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add logging related options
Date: Wed, 31 Dec 2025 05:23:03 +0000
Message-ID: <332935.rc2654823677@nixpkgs.nixlore.dev>
In-Reply-To: <332935.rc2654680363@nixpkgs.nixlore.dev>
References: <332935@nixpkgs.nixlore.dev> <332935.rc2654680363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332935#discussion_r2654823677
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -110,25 +110,18 @@ let
> [...]
> -        LogFormat "%h %l %u %t \"%r\" %>s %b" common
> -        LogFormat "%{Referer}i -> %U" referer
> -        LogFormat "%{User-agent}i" agent
> +    LogFormat "%h %l %u %t \"%r\" %>s %b \"%{Referer}i\" \"%{User-Agent}i\"" combined
> +    LogFormat "%h %l %u %t \"%r\" %>s %b" common
> +    LogFormat "%{Referer}i -> %U" referer
> +    LogFormat "%{User-agent}i" agent
> +    ${optionalString (cfg.logFormat == "custom") "LogFormat \"${cfg.comstomLogFormat}\" custom"}

As far as my tests went, this should be fixed with `escapeNixString`.
