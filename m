From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [24.05] linux_testing_bcachefs: fully deprecate in favor of 'linux_testing'
Date: Thu, 30 Nov 2023 21:20:18 +0000
Message-ID: <268394.rc1411273714@nixpkgs.nixlore.dev>
In-Reply-To: <268394.rc1405204542@nixpkgs.nixlore.dev>
References: <268394@nixpkgs.nixlore.dev> <268394.rc1405204542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268394#discussion_r1411273714
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -1,46 +0,0 @@
> [...]
> -      maintainers = with lib.maintainers; [ davidak Madouura pedrohlc raitobezarius YellowOnion ];
> -    };
> -  } // argsOverride;
> -
> -  structuredExtraConfig = with lib.kernel; {
> -    BCACHEFS_FS = module;
> -    BCACHEFS_QUOTA = option yes;
> -    BCACHEFS_POSIX_ACL = option yes;

I think these fall under sane defaults (similar quota/acl settings are set for other filesystems in the common config file) and the default should be to set them -- anyone who doesn't want posix acls or quotas (for whatever reason) is free to override it if they want. It's left up to the user in both cases.
