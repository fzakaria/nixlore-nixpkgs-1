From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitbutler (0.14.13) (macos)
Date: Mon, 02 Jun 2025 15:44:16 +0000
Message-ID: <394068.c2931321739@nixpkgs.nixlore.dev>
In-Reply-To: <394068@nixpkgs.nixlore.dev>
References: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068#issuecomment-2931321739
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> staging-next has not been merged into unstable yet, so unstable doesn't have the fix yet. Also, it's a "fix" because it just falls back to the non-custom certificate if it cannot read it, which, I expect, is not what you really want.

Ah, got it, yeah makes sense. Yup, that probably won't work for me, because in my case the custom cert is required to download anything.

> Also, is this happening with `sandbox=true` or `sandbox=false`? I expected this behaviour with `sandbox=true`, but not with `sandbox=false`. Can you confirm which is value you are using currently?

Actually, both. See my config that I linked earlier in this thread, which set `sandbox = true`.

I just changed it to `sandbox = false`, then ran `sudo launchctl kickstart -k  system/org.nixos.nix-daemon`, but the same error occurs:

```
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/khwrmv3vkmc60ig18h90rf0iadis95na-source`

❯ nix-build -A mdbook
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
cat: /etc/nix/MyCompanyRootCertificateCombined.pem: Permission denied
error: builder for '/nix/store/pyxfdhv37lbwjj2cqrqybvkkww5gns9s-mdbook-0.4.50-vendor-staging.drv' failed with exit code 1;
       last 8 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/g2c9xjv0wfmpwj0nbr3ay1afw44awyzd-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > /etc/nix/MyCompanyRootCertificateCombined.pem
       > cat: /etc/nix/MyCompanyRootCertificateCombined.pem: Permission denied
       For full logs, run 'nix log /nix/store/pyxfdhv37lbwjj2cqrqybvkkww5gns9s-mdbook-0.4.50-vendor-staging.drv'.
error: 1 dependencies of derivation '/nix/store/30n6s48n9nnql8jw8zyhjlvkj1d1yyhl-mdbook-0.4.50-vendor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wj0c96cd2qxcc3bfq12msn6221mz64xw-mdbook-0.4.50.drv' failed to build
```

Does that make sense (somehow)? 😅
