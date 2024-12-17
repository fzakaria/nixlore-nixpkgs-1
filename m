From: "jljox" <jljox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl: 0.10.9 -> 0.10.10
Date: Tue, 17 Dec 2024 06:16:50 +0000
Message-ID: <361641.rc1887954734@nixpkgs.nixlore.dev>
In-Reply-To: <361641.rc1887196455@nixpkgs.nixlore.dev>
References: <361641@nixpkgs.nixlore.dev> <361641.rc1887196455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361641#discussion_r1887954734
X-GitHub-Login: jljox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
> @@ -55,21 +53,19 @@ buildGoModule rec {
> [...]
> -          kclvm
> -          kclvm_cli
> -        ]
> -      }" \
> -      --prefix KCL_LIB_HOME : "${lib.makeLibraryPath [ kclvm ]}" \
> -      --prefix KCL_GO_DISABLE_INSTALL_ARTIFACT : false
> -  '';
> +  doCheck = !(with stdenv; isDarwin && isAarch64); # turning off tests in this case as ofBorg endlessly waits for a builder

I don't like it either.
The tests work and are not broken. For practical purposes they are not runnable on ofBorg as the build waits for ever to start the tests.
This was my attempt to speed up the build and not wait for ofBorg :)

What's the current policy/practice for not running a test on ofBorg for a given architecture?

Are you also saying that we don't need to wait for the tests phase to terminate instead?
