From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sun, 21 Jan 2024 01:42:48 +0000
Message-ID: <277661.rc1460702003@nixpkgs.nixlore.dev>
In-Reply-To: <277661.rc1460621068@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.rc1460621068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1460702003
X-GitHub-Login: appsforartists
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

Interesting.  Wouldn't have expected someone would want to do that.

I'm guessing you'd also need to use `cfg.package` in these places?

```nix
    environment.systemPackages = [ pkgs.handheld-daemon ];
    services.udev.packages = [ pkgs.handheld-daemon ];
    systemd.packages = [ pkgs.handheld-daemon ];
```
