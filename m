From: "brianmcgillion" <brianmcgillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_tenv_4.1.0=E2=86=92_4.2.4?=
Date: Tue, 25 Feb 2025 01:56:55 +0000
Message-ID: <384587.c2680169982@nixpkgs.nixlore.dev>
In-Reply-To: <384587@nixpkgs.nixlore.dev>
References: <384587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384587#issuecomment-2680169982
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@misuzu](https://github.com/misuzu) may I ask you please, why the automatic MR won't created? (like this: [#370428](https://github.com/NixOS/nixpkgs/pull/370428))

https://r.ryantm.com/log/tenv/2025-02-22.log shows that the update is actually failing to build so the bot cannot do the upgrade

the same error occurs with 4.2.0. i did not bisect the alphas and betas of the 4.2.0 release.

verified with

```
nixpkgs on  master [!] took 47s 
❯ nix-update --version=4.2.4 tenv
```
```
nixpkgs on  master [!] took 47s 
❯ nix build .#tenv
```

```
main module (github.com/tofuutils/tenv/v4) does not contain package github.com/tofuutils/tenv/v4/tools
       For full logs, run 'nix log /nix/store/vwz9f0rsigbgkrjcd15vdpzqkl713w6z-tenv-4.2.4.drv'.
error: builder for '/nix/store/vwz9f0rsigbgkrjcd15vdpzqkl713w6z-tenv-4.2.4.drv' failed with exit code 1;
```
