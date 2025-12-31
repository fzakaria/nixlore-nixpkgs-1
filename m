From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add logging related options
Date: Wed, 31 Dec 2025 02:53:35 +0000
Message-ID: <332935.rc2654680363@nixpkgs.nixlore.dev>
In-Reply-To: <332935.patch.cbcc071f1c53@nixpkgs.nixlore.dev>
References: <332935@nixpkgs.nixlore.dev> <332935.patch.cbcc071f1c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332935#discussion_r2654680363
X-GitHub-Login: shelvacu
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

This needs some sort of escaping. As it is now if I set 

```nix
customLogFormat = ''The X-Forwarded-For header was "%{X-Forwarded-For}", and here's some other stuff in quotes: "%l %u %t"'';
```

it will produce a syntactically invalid config.

Sorry I didn't catch this on the first review.
