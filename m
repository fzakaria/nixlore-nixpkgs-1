From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deploy-rs: `--targets` broke when passing more than two target
Date: Sat, 05 Jul 2025 10:32:23 +0000
Message-ID: <422524.c3038720484@nixpkgs.nixlore.dev>
In-Reply-To: <422524@nixpkgs.nixlore.dev>
References: <422524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422524#issuecomment-3038720484
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For ease I'd recommend just pulling the whole nixpkgs at the last version

https://lazamar.co.uk/nix-versions/?package=deploy-rs-unstable&version=2024-02-16&fullName=deploy-rs-unstable-2024-02-16&keyName=deploy-rs&revision=f27b62e789ceae5531852d8a015bae05ada145de&channel=nixos-25.05#instructions
```nix
let
    pkgs = import (builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/f27b62e789ceae5531852d8a015bae05ada145de.tar.gz";
    }) {};

    myPkg = pkgs.deploy-rs;
in
```
But if you do want to `overrideAttrs`:

> Due to the complexity of buildRustPackage you cannot merely use overrideAttrs to override a Rust derivation. For version changes in particular, you must also override the cargoDeps attribute ([see here](https://discourse.nixos.org/t/is-it-possible-to-override-cargosha256-in-buildrustpackage/4393/3)).

> For example, to override pkgs.just to [a later release](https://nixos.zulipchat.com/#narrow/stream/420166-offtopic/topic/just.20recipe.20grouping/near/440732100),
```nix
self: super: {
  just = super.just.overrideAttrs (oa: rec {
    name = "${oa.pname}-${version}";
    version = "1.27.0";
    src = super.fetchFromGitHub {
      owner = "casey";
      repo = oa.pname;
      rev = "refs/tags/${version}";
      hash = "sha256-xyiIAw8PGMgYPtnnzSExcOgwG64HqC9TbBMTKQVG97k=";
    };
    # Overriding `cargoHash` has no effect; we must override the resultant
    # `cargoDeps` and set the hash in its `outputHash` attribute.
    cargoDeps = oa.cargoDeps.overrideAttrs (super.lib.const {
      name = "${name}-vendor.tar.gz";
      inherit src;
      outputHash = "sha256-jMurOCr9On+sudgCzIBrPHF+6jCE/6dj5E106cAL2qw=";
    });

    doCheck = false;
  });
}
```
https://nixos.asia/en/buildRustPackage

---

Since there's no upstream fix the only option is a revert and since it was pretty old before the update that's not ideal either 🙃

`trivy repository https://github.com/serokell/deploy-rs --commit "5829cec63845eb50984dc8787b0edfe81bf5b980"`

<h3>Target `Cargo.lock`</h3>
<h4>Vulnerabilities (9)</h4>
<table>
    <tr>
        <th>Package</th>
        <th>ID</th>
        <th>Severity</th>
        <th>Installed Version</th>
        <th>Fixed Version</th>
    </tr>
    <tr>
        <td>`atty`</td>
        <td>GHSA-g98v-hv3f-hcfr</td>
        <td>LOW</td>
        <td>0.2.14</td>
        <td></td>
    </tr>
    <tr>
        <td>`mio`</td>
        <td>CVE-2024-27308</td>
        <td>HIGH</td>
        <td>0.7.6</td>
        <td>0.8.11</td>
    </tr>
    <tr>
        <td>`mio`</td>
        <td>CVE-2024-27308</td>
        <td>HIGH</td>
        <td>0.8.6</td>
        <td>0.8.11</td>
    </tr>
    <tr>
        <td>`time`</td>
        <td>CVE-2020-26235</td>
        <td>MEDIUM</td>
        <td>0.1.44</td>
        <td>0.2.23</td>
    </tr>
    <tr>
        <td>`tokio`</td>
        <td>CVE-2021-45710</td>
        <td>HIGH</td>
        <td>1.9.0</td>
        <td>1.8.4, 1.13.1</td>
    </tr>
    <tr>
        <td>`tokio`</td>
        <td>CVE-2023-22466</td>
        <td>MEDIUM</td>
        <td>1.9.0</td>
        <td>1.18.4, 1.20.3, 1.23.1</td>
    </tr>
    <tr>
        <td>`tokio`</td>
        <td>GHSA-4q83-7cq4-p6wg</td>
        <td>LOW</td>
        <td>1.9.0</td>
        <td>1.24.2, 1.20.4, 1.18.5</td>
    </tr>
    <tr>
        <td>`tokio`</td>
        <td>GHSA-rr8g-9fpq-6wmg</td>
        <td>LOW</td>
        <td>1.9.0</td>
        <td>1.44.2, 1.38.2, 1.43.1</td>
    </tr>
    <tr>
        <td>`whoami`</td>
        <td>GHSA-w5w5-8vfh-xcjq</td>
        <td>HIGH</td>
        <td>0.9.0</td>
        <td>1.5.0</td>
    </tr>
</table>
<h4>No Misconfigurations found</h4>
