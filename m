From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rush: init module
Date: Mon, 14 Apr 2025 07:15:38 +0000
Message-ID: <398463.rc2041547336@nixpkgs.nixlore.dev>
In-Reply-To: <398463.patch.24ad63ef2a4c@nixpkgs.nixlore.dev>
References: <398463@nixpkgs.nixlore.dev> <398463.patch.24ad63ef2a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398463#discussion_r2041547336
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rush.nix b/nixos/modules/programs/rush.nix
> @@ -0,0 +1,127 @@
> [...]
> +        };
> +      })
> +
> +      rec {
> +        programs.rush.shell = if cfg.wrap then config.security.wrapperDir + "/rush" else cfg.package;
> +
> +        environment = {
> +          shells = [ programs.rush.shell ];

```suggestion
      {
        programs.rush.shell = if cfg.wrap then config.security.wrapperDir + "/rush" else cfg.package;

        environment = {
          shells = [ cfg.shell ];
```
The rec is unnecessary, since you already use `cfg` everywhere else.
