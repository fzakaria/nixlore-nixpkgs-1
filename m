From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/omnom: init module
Date: Thu, 21 Nov 2024 22:08:01 +0000
Message-ID: <357830.rc1852973109@nixpkgs.nixlore.dev>
In-Reply-To: <357830.rc1852939018@nixpkgs.nixlore.dev>
References: <357830@nixpkgs.nixlore.dev> <357830.rc1852939018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357830#discussion_r1852973109
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -0,0 +1,178 @@
> [...]
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart =
> +          let
> +            args = lib.cli.toGNUCommandLineShell { } {
> +              config = "/etc/omnom/config.yml";
> +              d = cfg.debug;
> +            };

I wanted to make things more readable, but I guess it's a bit too much for just two flags.

Which one seems cleaner to you?

```nix
ExecStart = "${lib.getExe cfg.package} listen --config /etc/omnom/config.yml ${lib.optionalString cfg.debug "-d"}";
```

or

```nix
ExecStart =
  "${lib.getExe cfg.package} listen --config /etc/omnom/config.yml "
  + (lib.optionalString cfg.debug "-d");
```
