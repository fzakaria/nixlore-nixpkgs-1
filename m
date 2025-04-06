From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Sun, 06 Apr 2025 20:30:40 +0000
Message-ID: <396618.rc2030261814@nixpkgs.nixlore.dev>
In-Reply-To: <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev> <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618#discussion_r2030261814
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +        "-fno-asynchronous-unwind-tables"
> +        "-static"
> +        "-nostdlib"
> +        "-Wl,--gc-sections"
> +      ]
> +      ++ optionals (stdenv.cc.isGNU) [
> +        # avoid generating calls to memset() and memcpy()
> +        "-fno-tree-loop-distribute-patterns"

Can you explain to me why we need to avoid calling `mem(set|cpy)`? I understand it may cause issues without a libc, but `stdenv.cc.isGNU` assert that we are using glibc, right?
