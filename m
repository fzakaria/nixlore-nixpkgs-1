From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] swift: fix build with the new SDK pattern
Date: Thu, 10 Oct 2024 17:30:21 +0000
Message-ID: <346947.rc1795844334@nixpkgs.nixlore.dev>
In-Reply-To: <346947.rc1795803581@nixpkgs.nixlore.dev>
References: <346947@nixpkgs.nixlore.dev> <346947.rc1795803581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346947#discussion_r1795844334
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -158,7 +149,9 @@ let
>      # NOTE: @prog@ needs to be filled elsewhere.
>    };
>    swiftWrapper = runCommand "swift-wrapper.sh" wrapperParams ''
> -    substituteAll '${../wrapper/wrapper.sh}' "$out"
> +    # Make empty to avoid adding the SDK’s modules in the bootstrap wrapper. Otherwise, the SDK conflicts with the
> +    # shims the wrapper tries to build.
> +    darwinMinVersion="" substituteAll '${../wrapper/wrapper.sh}' "$out"

I see, I guess because they expect people to be using the system Swift for bootstrap on macOS?
