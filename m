From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rtkit: Add option for rtkit-daemon command-line args
Date: Wed, 04 Dec 2024 11:28:10 +0000
Message-ID: <299696.rc1869291782@nixpkgs.nixlore.dev>
In-Reply-To: <299696.patch.e2139b903b78@nixpkgs.nixlore.dev>
References: <299696@nixpkgs.nixlore.dev> <299696.patch.e2139b903b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299696#discussion_r1869291782
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
> @@ -20,19 +24,38 @@ with lib;
> [...]
> +    services.dbus.packages = [ package ];
>  
> -    systemd.packages = [ pkgs.rtkit ];
> +    systemd.packages = [ package ];
>  
> -    services.dbus.packages = [ pkgs.rtkit ];
> +    systemd.services.rtkit-daemon = {
> +      serviceConfig.ExecStart = [

```suggestion
      # Note: the first "" overrides the ExecStart from the upstream unit
      serviceConfig.ExecStart = [
```
