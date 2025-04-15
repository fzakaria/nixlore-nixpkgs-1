From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: init lsm option
Date: Tue, 15 Apr 2025 06:04:40 +0000
Message-ID: <395855.rc2043693520@nixpkgs.nixlore.dev>
In-Reply-To: <395855.rc2043583260@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev> <395855.rc2043583260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855#discussion_r2043693520
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/default.nix b/nixos/modules/security/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  config = lib.mkIf (lib.lists.length cfg.lsm > 0) {
> +    assertions = [
> +      {
> +        assertion =
> +          let
> +            keys = lib.map (v: builtins.elemAt (lib.splitString "=" v) 0) config.boot.kernelParams;

Do we need this first assertion then? I think it's looking for unique kernel option names, which may not be what we intended?
