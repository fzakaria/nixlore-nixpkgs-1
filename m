From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security: init lsm option
Date: Tue, 15 Apr 2025 04:49:08 +0000
Message-ID: <395855.rc2043583260@nixpkgs.nixlore.dev>
In-Reply-To: <395855.patch.b8402295a4cb@nixpkgs.nixlore.dev>
References: <395855@nixpkgs.nixlore.dev> <395855.patch.b8402295a4cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395855#discussion_r2043583260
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

I think the conflict @notashelf was referring to was duplicate things in the `lsm` part of the config, so you can just unique cfg.lsm. That being said, we should probably _also_ error if they provide security= anywhere regardless of what it is, if lsm is enabled.
