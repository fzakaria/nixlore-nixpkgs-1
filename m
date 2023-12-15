From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initrd verify stage 2
Date: Fri, 15 Dec 2023 07:30:55 +0000
Message-ID: <273593.rc1427643200@nixpkgs.nixlore.dev>
In-Reply-To: <273593.patch.65045b1dbce7@nixpkgs.nixlore.dev>
References: <273593@nixpkgs.nixlore.dev> <273593.patch.65045b1dbce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273593#discussion_r1427643200
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/initrd-verify.nix b/nixos/modules/system/boot/initrd-verify.nix
> @@ -0,0 +1,46 @@
> [...]
> +      systemd.services.verify-store = {
> +        requiredBy = [ "initrd-nixos-activation.service" ];
> +        before = [ "initrd-nixos-activation.service" ];
> +        requires = [ "initrd-fs.target" ];
> +        after = [ "initrd-fs.target" ];
> +        serviceConfig = {
> +          Type = "oneshot";
> +          ExecStart = "${nix}/bin/nix --experimental-features nix-command verify -r --store /sysroot --trusted-public-keys \"${lib.concatStringsSep " " cfg.trustedPublicKeys}\" ${if cfg.sigsNeeded == 0 then "--no-trust" else "--sigs-needed " + toString cfg.sigsNeeded} \${NIXOS_SYSTEM_CLOSURE}";

```suggestion
          ExecStart = "${nix}/bin/nix --extra-experimental-features nix-command verify -r --store /sysroot --trusted-public-keys \"${lib.concatStringsSep " " cfg.trustedPublicKeys}\" ${if cfg.sigsNeeded == 0 then "--no-trust" else "--sigs-needed " + toString cfg.sigsNeeded} \${NIXOS_SYSTEM_CLOSURE}";
```
I am not sure if it would be relevant if ca-derivations or similar are used in the closures.
