From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mpvScripts.{blacklistExtensions,_seekTo}:_unsta?= =?utf-8?q?ble-2022-10-02_=E2=86=92_2023-11-25?=
Date: Sun, 10 Dec 2023 02:19:08 +0000
Message-ID: <272108.rc1421672464@nixpkgs.nixlore.dev>
In-Reply-To: <272108.patch.941397c1b141@nixpkgs.nixlore.dev>
References: <272108@nixpkgs.nixlore.dev> <272108.patch.941397c1b141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272108#discussion_r1421672464
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
> @@ -1,27 +1,52 @@
> [...]
> +
> +        oldRev="$(jq -r .rev < ${toString ./occivink.json})"
> +        owner="$(jq -r .owner < ${toString ./occivink.json})"
> +        repo="$(jq -r .repo < ${toString ./occivink.json})"
> +
> +        prefetch="$(nix-prefetch-github --json $owner $repo)"
> +        rev="$(jq -r .rev <<< "$prefetch")"
> +        [ "$rev" != "$oldRev" ] || exit 0

```suggestion
        [ "$rev" != "$oldRev" ] || {
          >&2 echo There is no new version 
          exit 0
        }
```
