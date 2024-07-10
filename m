From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Wed, 10 Jul 2024 07:56:53 +0000
Message-ID: <324127.rc1671805191@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1669012119@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1669012119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1671805191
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

And that's where state belongs. I'd argue any directory other than the default should be created manually rather than having the module do so.
