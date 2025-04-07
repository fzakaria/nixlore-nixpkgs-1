From: "lbsekr" <lbsekr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/OCI-Containers: New option to initialise volumes
Date: Mon, 07 Apr 2025 09:10:56 +0000
Message-ID: <396677.rc2030808208@nixpkgs.nixlore.dev>
In-Reply-To: <396677.rc2030450221@nixpkgs.nixlore.dev>
References: <396677@nixpkgs.nixlore.dev> <396677.rc2030450221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396677#discussion_r2030808208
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

Yes, I totally agree. Personally, I use an S3-storage, but I wanted to give a simpler example. Do you have an idea? Maybe something more abstract like `cat backup.tar`?
