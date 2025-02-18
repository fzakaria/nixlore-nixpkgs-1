From: "alinarielle" <alinarielle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/synapse-auto-compressor: init
Date: Tue, 18 Feb 2025 20:23:35 +0000
Message-ID: <383168.rc1960541581@nixpkgs.nixlore.dev>
In-Reply-To: <383168.r2624874300@nixpkgs.nixlore.dev>
References: <383168@nixpkgs.nixlore.dev> <383168.r2624874300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383168#discussion_r1960541581
X-GitHub-Login: alinarielle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/rust-synapse-state-compress.nix b/nixos/modules/services/matrix/rust-synapse-state-compress.nix
> @@ -0,0 +1,109 @@
> [...]
> +in {
> +  options = {
> +    services.synapse-auto-compressor = {
> +      enable = lib.mkEnableOption "synapse-auto-compressor";
> +      package = lib.mkPackageOption pkgs "rust-synapse-state-compress";
> +      startAt = lib.mkOption {
> +        default = "@weekly";
> +        type = types.either types.str (types.listOf type.str);

types isn't in scope, lots of calls to attributes of `lib` follow but you forgot the `with lib;` (which is discouraged anyway for performance reasons, so just inherit the attributes at the beginning instead)
