From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/goldwarden: init, goldwarden: package GUI
Date: Sun, 24 Mar 2024 21:30:52 +0000
Message-ID: <293117.rc1536915508@nixpkgs.nixlore.dev>
In-Reply-To: <293117.patch.7ffcd69c1ff9@nixpkgs.nixlore.dev>
References: <293117@nixpkgs.nixlore.dev> <293117.patch.7ffcd69c1ff9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293117#discussion_r1536915508
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/goldwarden.nix b/nixos/modules/programs/goldwarden.nix
> @@ -0,0 +1,50 @@
> [...]
> +let
> +  cfg = config.programs.goldwarden;
> +in
> +{
> +  options.programs.goldwarden = {
> +    enable = lib.mkEnableOption "Goldwarden";
> +    package = lib.mkPackageOption pkgs "goldwarden" {};
> +    useSshAgent = lib.mkEnableOption "Goldwarden's SSH Agent";

Personally, I would activate the ssh agent by default, but it's fine if it stays disabled by default.
