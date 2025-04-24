From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Thu, 24 Apr 2025 19:25:57 +0000
Message-ID: <401281.rc2059093652@nixpkgs.nixlore.dev>
In-Reply-To: <401281.rc2058028287@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev> <401281.rc2058028287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#discussion_r2059093652
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -36,6 +36,8 @@ cargoSetupPostUnpackHook() {
>      @cargoConfig@
>  EOF
>  
> +    substituteInPlace .cargo/config.toml --subst-var-by BUILD_TOP "${NIX_BUILD_TOP:-/build-top}"

Just to make it a true noop. It's pretty hard to have a path start with `/build-top` on macOS (you'd need to edit `synthetic.conf` to let you put a mount point or symlink there) so remapping `/build-top` to `/build` is unlikely to affect anyone, but it does seem a bit nicer to make it map `/build` to `/build` instead in that case.
