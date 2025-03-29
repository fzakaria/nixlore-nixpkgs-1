From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_26: fix cross
Date: Sat, 29 Mar 2025 20:21:46 +0000
Message-ID: <393530.c2764229575@nixpkgs.nixlore.dev>
In-Reply-To: <393530@nixpkgs.nixlore.dev>
References: <393530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393530#issuecomment-2764229575
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think since this PR the following overlay no longer functions. Do you have a workaround? What am I doing wrong? Should I switch appendPatches and override?

```nix
nix_2_26 = (prev.nix_2_26.override {
  nix-store = prev.nix_2_26.libs.nix-store.override { aws-sdk-cpp = null; };
}).appendPatches (commonPatches ++ [
 # nix shell MANDIR https://github.com/NixOS/nix/pull/4702
 ./nix-shell-set-MANPATH.diff
]);
```

```
       error: attribute 'appendPatches' missing
       at /nix/store/n0xqm4x4ravrw60ghrcyd6wn6wi2fn4p-source/overlays/default.nix:489:16:
          488|     # https://github.com/NixOS/nix/pull/12503
          489|     nix_2_26 = (prev.nix_2_26.override {
             |                ^
          490|       nix-store = prev.nix_2_26.libs.nix-store.override { aws-sdk-cpp = null; };
```
