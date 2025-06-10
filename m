From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/restrict-suid-sgid: init
Date: Tue, 10 Jun 2025 14:39:24 +0000
Message-ID: <415579.rc2138081080@nixpkgs.nixlore.dev>
In-Reply-To: <415579.patch.f08a89fba40a@nixpkgs.nixlore.dev>
References: <415579@nixpkgs.nixlore.dev> <415579.patch.f08a89fba40a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415579#discussion_r2138081080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/restrict-suid-sgid.nix b/nixos/modules/security/restrict-suid-sgid.nix
> @@ -0,0 +1,59 @@
> [...]
> +        to create suid files for e.g. sudo and fuse to work correctly,
> +        while `systemd-tmpfiles-setup` and `systemd-tmpfiles-resetup`
> +        is being used by systemd internally to fix file permissions.
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {

```suggestion
  config = lib.mkIf cfg.enable {

  security.restrict-suid-sgid = options.security.restrict-suid-sgid.allowedServices.default;
```
otherwise setting one new list member will overwrite all existing which makes it hard to use correct. mkForce will work to overwrite everything.
