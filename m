From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Sun, 07 Jul 2024 15:51:46 +0000
Message-ID: <299309.rc1667719925@nixpkgs.nixlore.dev>
In-Reply-To: <299309.rc1659037690@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev> <299309.rc1659037690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#discussion_r1667719925
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -156,18 +155,12 @@ let
> [...]
>  
>              server = {
> -              host = mkOption {
> +              address = mkOption {
>                  type = types.str;
> -                default = "localhost";
> -                example = "0.0.0.0";
> +                default = "tcp://:9091/";

I could not find a way to make this work:

The first problem is that there can be multiple authelia instances, some using the old settings, and others using the new one -> The default value being applied to all, there will be problems.

If we suppose that there is only one instance, after fixing the condition (the settings are accessed with `cfg.instances.<name>.settings.server.{host,port,path}`), this still generates the `server.address` setting in the YAML file, with the value `null`.

I tried to instead conditionnaly set the `default` value by doing this:
```nix
address = mkOption ({
    type = types.str;

    example = "unix:///var/run/authelia.sock";
    description = "The address to listen on.";
  } // lib.optionalAttrs
    (
      let
        instance0 = builtins.elemAt (builtins.attrValues cfg.instances) 0;
      in
      if (instance0.settings.server.host != null) ||
        (instance0.settings.server.port != null) ||
        (instance0.settings.server.path != null) then
        warn "Please replace services.authelia.setings.{host,port,path} with services.authelia.settings.address, before release 4.39" false
      else true
    )
    {
      default = "tcp://:9091/";
    });
};
```
, but nix encounters an infinite recursion...
