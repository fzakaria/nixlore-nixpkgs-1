From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {linux,kmod}: patches for buidling with `CONFIG_MODULES` disabled
Date: Wed, 09 Dec 2026 14:35:54 +0000
Message-ID: <587564.rc4858161185@nixpkgs.nixlore.dev>
In-Reply-To: <587564.patch.792865d273bb@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev> <587564.patch.792865d273bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564#discussion_r4858161185
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209143554.a1-BnSbcyCcw6Zn-xbQtC3tFDmOcQflYl4wSlEmRuL4@z>

> diff --git a/pkgs/build-support/kernel/modules-closure.sh b/pkgs/build-support/kernel/modules-closure.sh
> @@ -1,7 +1,7 @@
>  # When no modules are built, the $out/lib/modules directory will not
>  # exist. Because the rest of the script assumes it does exist, we
>  # handle this special case first.

The comment should be changed. `aggregateModules` creates `lib/modules` even for kernels that don't have one since 4c2edecc43ffdb7b8d1ae80a2872e436fdd34b67. It's just empty when modules are disabled.
