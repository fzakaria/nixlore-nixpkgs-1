From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kavita: 0.7.1.4 -> 0.7.11.2
Date: Mon, 06 Nov 2023 17:34:35 +0000
Message-ID: <263649.rc1383714524@nixpkgs.nixlore.dev>
In-Reply-To: <263649.rc1383498562@nixpkgs.nixlore.dev>
References: <263649@nixpkgs.nixlore.dev> <263649.rc1383498562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263649#discussion_r1383714524
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
> @@ -2,7 +2,10 @@
>  
>  let
>    cfg = config.services.kavita;
> -in {
> +  settingsFormat = pkgs.formats.json { };
> +  appsettings = settingsFormat.generate "appsettings.json" ({ TokenKey = "@TOKEN@"; } // cfg.settings);
> +in
> +{

I used `mkChangedOptionModule` for ipAddresses, since the type was changed from a list of strings to a comma-separated string.
