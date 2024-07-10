From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Wed, 10 Jul 2024 10:21:09 +0000
Message-ID: <324127.rc1672016487@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1669012119@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1669012119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1672016487
X-GitHub-Login: Atemu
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

In that case you'd need an option like this one to make the service use it though, no?

I agree that the service shouldn't create it though, that should be explicitly left up to the user and communicated as such.
