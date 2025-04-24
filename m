From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Thu, 24 Apr 2025 17:45:51 +0000
Message-ID: <401281.rc2058948052@nixpkgs.nixlore.dev>
In-Reply-To: <401281.rc2058028287@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev> <401281.rc2058028287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#discussion_r2058948052
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -36,6 +36,8 @@ cargoSetupPostUnpackHook() {
>      @cargoConfig@
>  EOF
>  
> +    substituteInPlace .cargo/config.toml --subst-var-by BUILD_TOP "${NIX_BUILD_TOP:-/build-top}"

It would be a noop either way, right? Since if `$NIX_BUILD_TOP` isn't set, then our cwd likely won't be `/build` either.

I guess we can default it to `/build` just because of semantics -- I guess that's all you're suggesting?
