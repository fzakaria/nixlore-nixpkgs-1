From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: workaround upsteam issue 14778
Date: Mon, 02 Sep 2024 19:15:11 +0000
Message-ID: <292446.c2325220973@nixpkgs.nixlore.dev>
In-Reply-To: <292446@nixpkgs.nixlore.dev>
References: <292446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292446#issuecomment-2325220973
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> reproducer: `echo 'TCanvas c; TGLSAViewer vv(&c);' | result/bin/root`

Are there certain hardware/environment constraint for this reproducer to work?

I made a package test on the fly, and ~it works on my x86_64-linux NixOS laptop. (It builds successfully on branch `pr/root_workaround_14778` but segfault on branch `master`).~

Update: The package test builds successfully when the code segfaults in the ROOT REPL.

```sh
nix build --no-link --print-out-paths -L --impure --expr "with (import ./. { }); runCommand ''test-root-tglsaviewer'' { nativeBuildInputs = [ root ]; } ''set -eu -o pipefail; { echo 'TCanvas c; TGLSAViewer vv(&c)'; echo '.q'; } | root | tee \$out''"
```

However, it segfault when trying to build on nixbuild.net, no matter if I set `localSystem` to `x86_64-linux` or `aarch64-linux`.

```sh
sudo nix build --no-link --impure --expr "with (import ./. { localSystem = ''aarch64-linux''; }); runCommand ''test-root-tglsaviewer'' { nativeBuildInputs = [ root ]; } ''set -eu -o pipefail; { echo 'TCanvas c; TGLSAViewer vv(&c)'; echo '.q'; } | root | tee \$out''" --eval-store auto --store ssh-ng://eu.nixbuild.net -L
```

https://nixbuild.net/builds/3154408?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgyJGBwwYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEOjDwAESJAgAEiBeuzNI7RkvcrgFnEGP9XkASc8lVsFyjzGYjnJXNlJ1lBpAUwZDf4j0mMIFL2dM6IKGwAPU11gj-B7f-dYO9hKpYJCRwDhr5HZJru7SUcstszUJN-Ou_nrp1WQyWe-sVs4gBCIiCiDHCFq-fGt_wpHz3qL31K2Q3UcctaObpMVE5hoQqDs-3A==

```sh
sudo nix build --no-link --impure --expr "with (import ./. { localSystem = ''x86_64-linux''; }); runCommand ''test-root-tglsaviewer'' { nativeBuildInputs = [ root ]; } ''set -eu -o pipefail; { echo 'TCanvas c; TGLSAViewer vv(&c)'; echo '.q'; } | root | tee \$out''" --eval-store auto --store ssh-ng://eu.nixbuild.net -L
```

https://nixbuild.net/builds/3154603?t=EtkBCm8KBWJ1aWxkCgpidWlsZDpyZWFkGAMiCQoHCAcSAxCLAyINCgsIBBIHOgUKAxiBCDImCiQKAggbEgYIBRICCAUaFgoECgIIBQoICgYgrdeBwwYKBBoCCAAyFgoUCgIIGxIOCAISAxiACBIFEKvFwAESJAgAEiBPHvDg-2nCM-yfOLAVBn3x_VSpIsjZdP6llEy6HiisFBpA6Rwl7e02y2Ucouqft1JX8T7niwsDvJ_ZD3T5Kaj76ToTY0_4hK8JrftytcJm7hDGwSW58PM3s7HxTybBvsplAyIiCiDm65RxOuG63Qn1T7z8cAWRFl2r5WGaYKsKzWF6KuE8bQ==
