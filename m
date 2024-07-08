From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 08 Jul 2024 17:19:47 +0000
Message-ID: <324127.rc1669012119@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1669012119
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,247 @@
> [...]
> +  options.services.immich = {
> +    enable = mkEnableOption "Immich";
> +    package = lib.mkPackageOption pkgs "immich" {};
> +
> +    mediaLocation = mkOption {
> +      type = types.path;
> +      default = "/var/lib/immich";
> +      description = "Directory used to store media files. If this directory already exists the immich user has to be able to read and write to it.";

```suggestion
      description = "Directory used to store media files. If it is not the default the immich user has to be able to read and write to the directory.";
```
Only `/var/lib/immich` is created via `serviceConfig.StateDirectory`.
