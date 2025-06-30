From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove Perl-based switch-to-configuration
Date: Mon, 30 Jun 2025 04:00:52 +0000
Message-ID: <414882.rc2174169358@nixpkgs.nixlore.dev>
In-Reply-To: <414882.patch.c59d4343f9b1@nixpkgs.nixlore.dev>
References: <414882@nixpkgs.nixlore.dev> <414882.patch.c59d4343f9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414882#discussion_r2174169358
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switchable-system.nix b/nixos/modules/system/activation/switchable-system.nix
> @@ -5,101 +5,49 @@
> [...]
> -  options.system.switch = {
> -    enable = lib.mkOption {
> -      type = lib.types.bool;
> -      default = true;
> -      description = ''
> -        Whether to include the capability to switch configurations.
> +  imports = [
> +    (lib.mkRemovedOptionModule [ "system" "switch" "enableNg" ] ''

Removing this option unnecessarily crashes eval on peoples machines. It could have been kept around for at least a while with a warning that it is going to be removed.
