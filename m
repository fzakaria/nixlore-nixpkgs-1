From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vlagent: init at 1.25.0
Date: Mon, 14 Jul 2025 18:09:00 +0000
Message-ID: <424934.rc2205519292@nixpkgs.nixlore.dev>
In-Reply-To: <424934.patch.37deae36ba72@nixpkgs.nixlore.dev>
References: <424934@nixpkgs.nixlore.dev> <424934.patch.37deae36ba72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424934#discussion_r2205519292
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/vlagent.nix b/nixos/modules/services/monitoring/vlagent.nix
> @@ -0,0 +1,111 @@
> [...]
> +    package = lib.mkPackageOption pkgs "vlagent" { };
> +
> +    remoteWrite = {
> +      url = lib.mkOption {
> +        default = null;
> +        type = lib.types.nullOr lib.types.str;
> +        description = ''
> +          Endpoint for prometheus compatible remote_write

this is not actually a prometheus endpoint, is it?
