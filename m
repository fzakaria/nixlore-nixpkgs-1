From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/localsend: add package option & allow udp port
Date: Sun, 20 Oct 2024 10:04:56 +0000
Message-ID: <333485.rc1807751554@nixpkgs.nixlore.dev>
In-Reply-To: <333485.rc1749039053@nixpkgs.nixlore.dev>
References: <333485@nixpkgs.nixlore.dev> <333485.rc1749039053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333485#discussion_r1807751554
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
> @@ -12,14 +12,19 @@ in
>    options.programs.localsend = {
>      enable = lib.mkEnableOption "localsend, an open source cross-platform alternative to AirDrop";
>  
> -    openFirewall = lib.mkEnableOption "opening the firewall port ${toString firewallPort} for receiving files" // {
> -      default = true;
> -    };
> +    package = lib.mkPackageOption pkgs "localsend" { };

Honestly, I don't think that note in the documentation is helpful. There are no clear guidelines as to when we should or shouldn't have a `package` option. I have had numerous occasions, where I would have preferred to have a `package` option, as overlays are always more work to write and maintain.
