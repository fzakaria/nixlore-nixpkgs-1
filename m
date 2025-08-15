From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Fri, 15 Aug 2025 20:36:08 +0000
Message-ID: <313013.c3192674416@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-3192674416
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qubitnano Looks like this doesn't build anymore, I suspect updating the derivations to the latest commit would fix it though since they [moved the dependency](https://github.com/Zelda64Recomp/Zelda64Recomp/commit/a2151030028b85241f80e9ee1db15da647e5a25a) in question directly into the project instead of using a submodule.

**EDIT**: It looks like the issue is caused by the `slot_map` submodule moving from https://github.com/SergeyMakeev/slot_map to https://github.com/SergeyMakeev/SlotMap.

I believe this would be fixed by https://github.com/SergeyMakeev/SlotMap/issues/6 if that issue is addressed.

```sh
❯ NIXPKGS_ALLOW_UNFREE=1 nix run 'github:qubitnano/nixpkgs?ref=pr/recomp#zelda64recomp' --impure
error: builder for '/nix/store/dpn0i0as6v3lvqgk6zfq3nlqssymmq5m-source.drv' failed with exit code 128;
       last 25 log lines:
       > Submodule path 'lib/rt64/src/contrib/volk': checked out '466085407d5d2f50583fd663c1d65f93a7709d3e'
       > remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
       > remote: Enumerating objects: 81, done.
       > remote: Counting objects: 100% (81/81), done.
       > remote: Compressing objects: 100% (42/42), done.
       > remote: Total 43 (delta 33), reused 4 (delta 0), pack-reused 0 (from 0)
       > Unpacking objects: 100% (43/43), 18.72 KiB | 1.04 MiB/s, done.
       > From https://github.com/Cyan4973/xxHash
       >  * branch            1864a50c9b5cf8500d8e9e61ed92aa0dd3772750 -> FETCH_HEAD
       > Submodule path 'lib/rt64/src/contrib/xxHash': checked out '1864a50c9b5cf8500d8e9e61ed92aa0dd3772750'
       > remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
       > remote: Enumerating objects: 471, done.
       > remote: Counting objects: 100% (471/471), done.
       > remote: Compressing objects: 100% (228/228), done.
       > remote: Total 246 (delta 206), reused 26 (delta 7), pack-reused 0 (from 0)
       > Receiving objects: 100% (246/246), 107.90 KiB | 2.40 MiB/s, done.
       > Resolving deltas: 100% (206/206), completed with 194 local objects.
       > From https://github.com/facebook/zstd
       >  * branch            0ff651dd876823b99fa5c5f53292be28381aee9b -> FETCH_HEAD
       > Submodule path 'lib/rt64/src/contrib/zstd': checked out '0ff651dd876823b99fa5c5f53292be28381aee9b'
       > remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
       > fatal: remote error: upload-pack: not our ref b8ac8ebd89aa1cd18f20ce6e4ad1cac716f1933f
       > fatal: Fetched in submodule path 'lib/slot_map', but it did not contain b8ac8ebd89aa1cd18f20ce6e4ad1cac716f1933f. Direct fetching of that commit failed.
       > fatal: remote error: upload-pack: not our ref b8ac8ebd89aa1cd18f20ce6e4ad1cac716f1933f
       > fatal: Fetched in submodule path 'lib/slot_map', but it did not contain b8ac8ebd89aa1cd18f20ce6e4ad1cac716f1933f. Direct fetching of that commit failed.
       For full logs, run:
         nix log /nix/store/dpn0i0as6v3lvqgk6zfq3nlqssymmq5m-source.drv
error: 1 dependencies of derivation '/nix/store/ppd4zhs3h24q3xlvm7l5zzr3kr83jhzx-zelda64recomp-1.2.0.drv' failed to build
```
