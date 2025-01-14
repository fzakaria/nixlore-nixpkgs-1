From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Tue, 14 Jan 2025 22:33:59 +0000
Message-ID: <373042.rc1915701253@nixpkgs.nixlore.dev>
In-Reply-To: <373042.rc1915191327@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.rc1915191327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1915701253
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/rustic.nix b/nixos/modules/services/backup/rustic.nix
> @@ -0,0 +1,445 @@
> [...]
> +  };
> +in
> +{
> +  options.services.rustic = {
> +    enable = lib.mkEnableOption "rustic";
> +    package = lib.mkPackageOption pkgs "rustic" { };
> +
> +    checkProfiles = lib.mkOption {

I've noticed that other modules that provide automated checks also provide a way to disable them, so I followed suit :sweat_smile:  I also don't really see a point, but I guess automated checks are sometimes broken and need to be bypassed? That's also why it's defaulted to `true`
