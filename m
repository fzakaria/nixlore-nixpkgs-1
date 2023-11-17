From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bcachefs: soft-deprecate 'linuxPackages_testing_bcachefs'
Date: Fri, 17 Nov 2023 07:28:59 +0000
Message-ID: <267640.rc1396801712@nixpkgs.nixlore.dev>
In-Reply-To: <267640.patch.890cf0a79c93@nixpkgs.nixlore.dev>
References: <267640@nixpkgs.nixlore.dev> <267640.patch.890cf0a79c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267640#discussion_r1396801712
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -99,8 +99,7 @@ in
>        system.fsPackages = [ pkgs.bcachefs-tools ];
>  
>        # use kernel package with bcachefs support until it's in mainline

It's already in mainline, you should replace the comment with something along the lines of
```suggestion
      # Linux 6.7 is required for bcachefs support
      # FIXME: replace this with linuxPackages_latest when 6.7 is released, remove this line when the LTS version is at least 6.7
```
