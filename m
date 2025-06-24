From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Tue, 24 Jun 2025 08:12:13 +0000
Message-ID: <419487.rc2163255020@nixpkgs.nixlore.dev>
In-Reply-To: <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.patch.33dfc47d5e3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2163255020
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/timekpr.nix b/nixos/modules/services/security/timekpr.nix
> @@ -0,0 +1,44 @@
> +{ pkgs, lib, config, ... }:
> +let
> +  cfg = config.services.timekpr;
> +  targetBaseDir = "/var/lib/timekpr";
> +  timekprUser = "root";
> +  timekprGroup = "root";

Running the service as root can pose a security risk; consider using a dedicated unprivileged user for running Timekpr-nExT if supported by the upstream design.
```suggestion
  timekprUser = "timekpr";
  timekprGroup = "timekpr";
```
