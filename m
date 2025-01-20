From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stage-2-init: fix false positives for RO Nix store mounts
Date: Mon, 20 Jan 2025 08:17:23 +0000
Message-ID: <375257.rc1921967301@nixpkgs.nixlore.dev>
In-Reply-To: <375257.patch.2f3a80c96f69@nixpkgs.nixlore.dev>
References: <375257@nixpkgs.nixlore.dev> <375257.patch.2f3a80c96f69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375257#discussion_r1921967301
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -69,7 +69,8 @@ fi
>  chown -f 0:30000 /nix/store
>  chmod -f 1775 /nix/store
>  if [ -n "@readOnlyNixStore@" ]; then
> -    if ! [[ "$(findmnt --noheadings --output OPTIONS /nix/store)" =~ ro(,|$) ]]; then
> +    # #375257: Ensure that we pick the "top" (i.e. last) mount so we don't get a false positive for a lower mount.
> +    if ! [[ "$(findmnt --noheadings --output OPTIONS /nix/store | tail -n1)" =~ (^|,)ro(,|$) ]]; then

Is this equivalent?

```suggestion
    if ! [[ "$(findmnt --first-only --noheadings --output OPTIONS /nix/store)" =~ (^|,)ro(,|$) ]]; then
```
