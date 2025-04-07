From: "lbsekr" <lbsekr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/OCI-Containers: New option to initialise volumes
Date: Mon, 07 Apr 2025 09:51:34 +0000
Message-ID: <396677.rc2030889226@nixpkgs.nixlore.dev>
In-Reply-To: <396677.rc2030450221@nixpkgs.nixlore.dev>
References: <396677@nixpkgs.nixlore.dev> <396677.rc2030450221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396677#discussion_r2030889226
X-GitHub-Login: lbsekr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -211,24 +214,66 @@ let
> [...]
>          volumes = mkOption {
> -          type = with types; listOf str;
> +          type = with types; oneOf [ (listOf str) (attrsOf (nullOr (submodule {
> +            options = {
> +              tarballStream = mkOption {
> +                type = with types; str;
> +                description = "Command that writes the initialization tarball (.tar) for the volume to stdout.";
> +                example = "${pkgs.wget}/bin/wget -q0- http://my.backup.server/service/backup-latest.tar";

Hm. We need to specify either a tarball stream on stdout or a path to a file. So that we can initialise the volume. Personally, I would not prefer the path-to-file option. If I wanted to initialize from an tarball, I would have to write the tarball somewhere first, and then clean it up afterwards and on script failures, which would introduce complexity. 

If you have a better idea how to provide the tarball, I am open to suggestions. 

I would still only accept tarballs, because podman already has really great integration over importing/exporting volumes as tarballs. And I hope docker will adapt to the new cli options in the future.

Thank you so far for your review and input 👍🏻
