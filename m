From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/localsend: add package option & allow udp port
Date: Sun, 08 Sep 2024 02:08:35 +0000
Message-ID: <333485.rc1749039053@nixpkgs.nixlore.dev>
In-Reply-To: <333485.patch.0b097987fe34@nixpkgs.nixlore.dev>
References: <333485@nixpkgs.nixlore.dev> <333485.patch.0b097987fe34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333485#discussion_r1749039053
X-GitHub-Login: dotlambda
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

What's the point?

> **Note**: You shouldn’t necessarily make package options for all of your modules. You can always overwrite a specific package throughout nixpkgs by using [nixpkgs overlays](https://nixos.org/manual/nixpkgs/stable/#chap-overlays).

https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/development/option-declarations.section.md#mkpackageoption-sec-option-declarations-util-mkpackageoption
