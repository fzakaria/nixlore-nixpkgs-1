From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qgroundcontrol: init module
Date: Tue, 09 Jul 2024 21:35:31 +0000
Message-ID: <325880.rc1671268197@nixpkgs.nixlore.dev>
In-Reply-To: <325880.patch.b480a4b396b5@nixpkgs.nixlore.dev>
References: <325880@nixpkgs.nixlore.dev> <325880.patch.b480a4b396b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325880#discussion_r1671268197
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/qgroundcontrol.nix b/nixos/modules/programs/qgroundcontrol.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +    # ModemManager is known to interfere with serial connections;
> +    # qgroundcontrol recommends disabling it
> +    systemd.services.ModemManager.enable = lib.mkDefault false;
> +
> +    # Security wrapper
> +    security.wrappers.qgroundcontrol = {
> +      source = "${pkgs.qgroundcontrol}/bin/qgroundcontrol";

This binary name is off. The package seems to provide `QGroundControl`. Maybe it's better to just retrieve it through a function anyway.

```suggestion
      source = lib.getExe pkgs.qgroundcontrol;
```
