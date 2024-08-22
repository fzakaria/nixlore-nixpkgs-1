From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.05] zed-editor: remove package
Date: Thu, 22 Aug 2024 16:56:24 +0000
Message-ID: <336568.r2255178727@nixpkgs.nixlore.dev>
In-Reply-To: <336568@nixpkgs.nixlore.dev>
References: <336568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336568#pullrequestreview-2255178727
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```log
❯  nix build github:nixos/nixpkgs/refs/pull/336568/merge#zed-editor   
error:
       … while evaluating a branch condition
         at /nix/store/lh2clj5fl2nn0xyaa81cmrcarr5ndzqb-source/pkgs/top-level/aliases.nix:33:5:
           32|   removeDistribute = alias: with lib;
           33|     if isDerivation alias then
             |     ^
           34|       dontDistribute alias

       … while evaluating a branch condition
         at /nix/store/lh2clj5fl2nn0xyaa81cmrcarr5ndzqb-source/pkgs/top-level/aliases.nix:26:5:
           25|   removeRecurseForDerivations = alias: with lib;
           26|     if alias.recurseForDerivations or false
             |     ^
           27|     then removeAttrs alias [ "recurseForDerivations" ]

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: 'zed-editor' has been removed from nixos-24.05 since it was outdated (and newer versions cannot be backported as they require rust>=1.80 which is not present on this channel). Please install it from a more recent nixpkgs channel like nixos-unstable.
```

Reviewed-by: JohnRTitor <JohnRTitor@users.noreply.github.com>
