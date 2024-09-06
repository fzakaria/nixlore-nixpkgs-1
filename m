From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs_2_2: 2.2.5 -> 2.2.6
Date: Fri, 06 Sep 2024 19:41:10 +0000
Message-ID: <339696.rc1747633259@nixpkgs.nixlore.dev>
In-Reply-To: <339696.rc1747616117@nixpkgs.nixlore.dev>
References: <339696@nixpkgs.nixlore.dev> <339696.rc1747616117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339696#discussion_r1747633259
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -184,6 +184,7 @@ let
>  
>        # Add Bash completions.
>        install -v -m444 -D -t $out/share/bash-completion/completions contrib/bash_completion.d/zfs
> +    '' + optionalString (lib.versionOlder version "2.2.6") ''

Yea, this is not conditional on `buildUser`. In fact, I actually think the line above it isn't even necessary in 2.2.*. Will add this to my zfs fixes pr: https://github.com/NixOS/nixpkgs/pull/340165
