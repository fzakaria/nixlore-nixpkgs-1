From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ssh3: init at 0.1.7, nixos/ssh3: init
Date: Tue, 16 Apr 2024 15:58:03 +0000
Message-ID: <274704.rc1567609468@nixpkgs.nixlore.dev>
In-Reply-To: <274704.patch.43c45f828393@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev> <274704.patch.43c45f828393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704#discussion_r1567609468
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/ssh3-server.nix b/nixos/modules/services/networking/ssh/ssh3-server.nix
> @@ -0,0 +1,94 @@
> [...]
> +      enable = mkEnableOption "ssh3-server, a SSH3 (QUIC+TLS 1.3) server for secure remote logins";
> +
> +      package = mkPackageOptionMD pkgs "ssh3" { };
> +      listenAddresses = mkOption {
> +        type = with types; listOf (submodule {
> +          options = {
> +            addr = mkOption {
> +              type = types.str;

As there is a `with types;`, `str` is already in the scope, maybe a toplevel `inherit (lib.types) ....` would be better
