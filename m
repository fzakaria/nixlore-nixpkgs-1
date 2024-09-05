From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/orca: init, enable by default on Plasma
Date: Thu, 05 Sep 2024 08:54:03 +0000
Message-ID: <339069.rc1745077202@nixpkgs.nixlore.dev>
In-Reply-To: <339069.rc1745075124@nixpkgs.nixlore.dev>
References: <339069@nixpkgs.nixlore.dev> <339069.rc1745075124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339069#discussion_r1745077202
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/orca.nix b/nixos/modules/services/accessibility/orca.nix
> @@ -0,0 +1,25 @@
> [...]
> +    mkIf
> +    mkPackageOption
> +    ;
> +in
> +{
> +  options.services.orca = {
> +    enable = mkEnableOption "Orca screen reader";
> +    package = mkPackageOption pkgs "orca" { };

I like having `.package` options even for stuff like this, simply as a convenience thing.
