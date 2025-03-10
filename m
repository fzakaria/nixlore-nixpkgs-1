From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/opendkim: Add selector in multi domain
Date: Mon, 10 Mar 2025 15:51:38 +0000
Message-ID: <381432.rc1987576636@nixpkgs.nixlore.dev>
In-Reply-To: <381432.rc1983363500@nixpkgs.nixlore.dev>
References: <381432@nixpkgs.nixlore.dev> <381432.rc1983363500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381432#discussion_r1987576636
X-GitHub-Login: liberodark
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

I think that is better : 

```
[
  "-f"
  "-l"
  "-p"
  cfg.socket
] ++ (if cfg.domainConfigs != { } then [
  "-x"
  configFile
] else
  [
    "-d"
    cfg.domains
    "-k"
    "${cfg.keyPath}/${cfg.selector}.private"
    "-s"
    cfg.selector
  ] ++ lib.optionals (cfg.configFile != null) [
    "-x"
    cfg.configFile
  ]
);
```
