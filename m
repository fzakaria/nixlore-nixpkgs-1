From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] getdns: add option to compile for stub mode only
Date: Wed, 05 Feb 2025 19:34:40 +0000
Message-ID: <366065.rc1943561126@nixpkgs.nixlore.dev>
In-Reply-To: <366065@nixpkgs.nixlore.dev>
References: <366065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366065#discussion_r1943561126
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -30,7 +30,7 @@ in {
>        settings = mkOption {
>          type = types.attrsOf settingsFormat.type;
>          example = lib.literalExpression ''
> -          pkgs.stubby.passthru.settingsExample // {
> +          (builtins.fromJSON (builtins.readFile pkgs.stubby.stubbyExampleJson)) // {

Isn't this an IFD?
