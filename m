From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sat, 20 Jan 2024 23:25:13 +0000
Message-ID: <277661.rc1460689991@nixpkgs.nixlore.dev>
In-Reply-To: <277661.rc1460621068@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.rc1460621068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1460689991
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
> @@ -0,0 +1,43 @@
> [...]
> +      description = "Handheld Daemon";
> +
> +      wantedBy = [ "multi-user.target" ];
> +
> +      restartIfChanged = true;
> +
> +      serviceConfig = {
> +        ExecStart = "${ pkgs.handheld-daemon }/bin/hhd --user ${ cfg.user }";

It would make it easier to override the package, in case you'd want to do any changes to the package. Example:

```nix
services.handheldDaemon.package = pkgs.handheld-daemon.override {
  python3 = pkgs.python38;
};
```
