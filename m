From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/opendkim: Add selector in multi domain
Date: Thu, 06 Mar 2025 18:57:25 +0000
Message-ID: <381432.rc1983901035@nixpkgs.nixlore.dev>
In-Reply-To: <381432.rc1983363500@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev> <381432.rc1983363500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432#discussion_r1983901035
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/opendkim.nix b/nixos/modules/services/mail/opendkim.nix
> @@ -9,28 +9,57 @@ let
> [...]
> +        "${cfg.keyPath}/${cfg.selector}.private"
> +        "-s"
> +        cfg.selector
> +      ]
> +      ++ lib.optionals (cfg.configFile != null) [
> +        "-x"
> +        cfg.configFile
> +      ];

This should work if I have understood correctly (just read `opendkim --help` though)
