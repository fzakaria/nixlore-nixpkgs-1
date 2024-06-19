From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce 10.13 xnu
Date: Wed, 19 Jun 2024 12:15:04 +0000
Message-ID: <273016.rc1646059329@nixpkgs.nixlore.dev>
In-Reply-To: <273016.rc1644809990@nixpkgs.nixlore.dev>
References: <273016@nixpkgs.nixlore.dev> <273016.rc1644809990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273016#discussion_r1646059329
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/10.13.6.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +    substituteInPlace makedefs/MakeInc.def \
> +      --replace-fail "-c -S -m" "-c -m"
> +
> +    substituteInPlace makedefs/MakeInc.top \
> +      --replace-fail "MEMORY_SIZE := " 'MEMORY_SIZE := 1073741824 # '
> +
> +    substituteInPlace libsyscall/xcodescripts/mach_install_mig.sh \

I figure we don't actually know better than Apple with regard to the header that affects.

Noticed I forgot to drop the trailing backslash though. That's the only real change in the new force-push.

The 10.13.6.nix is supposed to be easily diffable with default.nix, without affecting the old source release builds yet. Switching over will be done all at once, probably renaming all the 10.13.6 -> default. Though depending on whether aarch64-darwin needs certain source releases to build it's possible some sort of split will be retained.
