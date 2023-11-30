From: "sielicki" <sielicki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [24.05] linux_testing_bcachefs: fully deprecate in favor of 'linux_testing'
Date: Thu, 30 Nov 2023 21:22:42 +0000
Message-ID: <268394.rc1411275767@nixpkgs.nixlore.dev>
In-Reply-To: <268394.rc1405204542@nixpkgs.nixlore.dev>
References: <268394@nixpkgs.nixlore.dev> <268394.rc1405204542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268394#discussion_r1411275767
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

If you feel strongly that these should not be explicitly added there, then I'd agree that the warning (and backport) is required, there's a good chance this can brick an install.
