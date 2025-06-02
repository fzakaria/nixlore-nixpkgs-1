From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitbutler (0.14.13) (macos)
Date: Mon, 02 Jun 2025 12:57:10 +0000
Message-ID: <394068.c2930575398@nixpkgs.nixlore.dev>
In-Reply-To: <394068@nixpkgs.nixlore.dev>
References: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068#issuecomment-2930575398
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the info.
> 
> Looking at the logs you sent, you might have accidentally removed the `hash` from `src` instead of `cargoDeps`.

Ahh, the syntax of that changed in the meantime, that was also why the patch didn't apply.
Used this now instead:

```nix
  useFetchCargoVendor = true;
  cargoHash = "";
```

> You don't have to send the part where it prints the entire certificate, only the part where it say that it was able to read it successfully or it got permission denied.

So yeah, looks like it is trying to take the certificate from `/etc/nix/...` during the `buildPhase`, which should indeed not be allowed..

```
$ nix-build -A mdbook
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
these 3 derivations will be built:
  /nix/store/pyxfdhv37lbwjj2cqrqybvkkww5gns9s-mdbook-0.4.50-vendor-staging.drv
  /nix/store/30n6s48n9nnql8jw8zyhjlvkj1d1yyhl-mdbook-0.4.50-vendor.drv
  /nix/store/wj0c96cd2qxcc3bfq12msn6221mz64xw-mdbook-0.4.50.drv
building '/nix/store/pyxfdhv37lbwjj2cqrqybvkkww5gns9s-mdbook-0.4.50-vendor-staging.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/g2c9xjv0wfmpwj0nbr3ay1afw44awyzd-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: buildPhase
/etc/nix/MyCompanyRootCertificateCombined.pem
cat: /etc/nix/MyCompanyRootCertificateCombined.pem: Operation not permitted
error: builder for '/nix/store/pyxfdhv37lbwjj2cqrqybvkkww5gns9s-mdbook-0.4.50-vendor-staging.drv' failed with exit code 1;
       last 8 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/g2c9xjv0wfmpwj0nbr3ay1afw44awyzd-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > /etc/nix/MyCompanyRootCertificateCombined.pem
       > cat: /etc/nix/MyCompanyRootCertificateCombined.pem: Operation not permitted
       For full logs, run 'nix log /nix/store/pyxfdhv37lbwjj2cqrqybvkkww5gns9s-mdbook-0.4.50-vendor-staging.drv'.
error: 1 dependencies of derivation '/nix/store/30n6s48n9nnql8jw8zyhjlvkj1d1yyhl-mdbook-0.4.50-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wj0c96cd2qxcc3bfq12msn6221mz64xw-mdbook-0.4.50.drv' failed to build
```

To be clear, I didn't configure the certificate itself through Nix (e.g., using `cacert.` in my NixOS config), but simply created the symlink at `/etc/nix/MyCompanyRootCertificateCombined.pem` manually.

> Btw a "fix" for unreadable certs ([#401942](https://github.com/NixOS/nixpkgs/pull/401942)) was merged into staging-next, so keep an eye out for that: [#412425](https://github.com/NixOS/nixpkgs/pull/412425) (25.05 will probably only get this fix in a later staging-25.05-next cycle...)

I'm on unstable, so should already have that, I _think_.
My current flake input for `nixpkgs`:

```
$ nix flake metadata
...
nixpkgs: github:nixos/nixpkgs/063f43f2dbdef86376cc29ad646c45c46e93234c?narHash=sha256-6m1Y3/4pVw1RWTsrkAK2VMYSzG4MMIj7sqUy7o8th1o%3D (2025-05-23 18:48:26)
...
```

> But maybe it's not fixed by it, since your problems seem a little bit more nuanced that that... In any case, once you send the logs, maybe I can figure something out.

Sure! Thank you very much! :)
