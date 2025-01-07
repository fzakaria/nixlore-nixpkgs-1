From: "DictXiong" <DictXiong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doh-server: init
Date: Tue, 07 Jan 2025 08:38:55 +0000
Message-ID: <371075.rc1905090054@nixpkgs.nixlore.dev>
In-Reply-To: <371075.rc1903315130@nixpkgs.nixlore.dev>
References: <371075@nixpkgs.nixlore.dev> <371075.rc1903315130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371075#discussion_r1905090054
X-GitHub-Login: DictXiong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/doh-server.nix b/nixos/modules/services/networking/doh-server.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +let
> +  cfg = config.services.doh-server;
> +  toml = pkgs.formats.toml { };
> +  configFile = toml.generate "config.toml" cfg.settings;
> +in
> +{
> +  options.services.doh-server = {

This package (https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/dn/dns-over-https/package.nix) provides a server (doh-server) and a client (doh-client). Maybe this leads to two different services (and so modules), IMO.
