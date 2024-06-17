From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flood: init
Date: Mon, 17 Jun 2024 17:07:46 +0000
Message-ID: <317530.rc1643140944@nixpkgs.nixlore.dev>
In-Reply-To: <317530.rc1643128004@nixpkgs.nixlore.dev>
References: <317530@nixpkgs.nixlore.dev> <317530.rc1643128004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317530#discussion_r1643140944
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,115 @@
> [...]
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ thiagokokada ];
> +
> +  options.services.flood = {
> +    enable = lib.mkEnableOption "flood";
> +    package = lib.mkPackageOption pkgs "flood" { };
> +    openFirewall = lib.mkEnableOption "" // {

It opens the firewall ports: https://github.com/NixOS/nixpkgs/pull/317530/files#diff-9cac63135951b34a3d402ec244c73ab992337c7eec80645de5a755b982c25371R110-R112
