From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initrd verify stage 2
Date: Sun, 31 Dec 2023 12:38:08 +0000
Message-ID: <273593.rc1438877499@nixpkgs.nixlore.dev>
In-Reply-To: <273593.rc1427643200@nixpkgs.nixlore.dev>
References: <273593@nixpkgs.nixlore.dev> <273593.rc1427643200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273593#discussion_r1438877499
X-GitHub-Login: nicoonoclaste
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

What do you mean?  Content-address derivations have the hash _in their path_ measure their contents, but it's not checked at boot- or access-time.

AFAIK, `nix store verify` still checks that the contents of CA derivations match their NAR hash, per [the description]:
> For each path, it checks that
> - its contents match the NAR hash recorded in the Nix database; and
> - it is trusted, that is, it is signed by at least one trusted signing key, is content-addressed, or is built locally ("ultimately trusted").

That does lead to an interesting question, though: could an adversary manipulate the Nix db to change a CA derivation's expected hash ?

[the description]: https://nixos.org/manual/nix/unstable/command-ref/new-cli/nix3-store-verify#description
