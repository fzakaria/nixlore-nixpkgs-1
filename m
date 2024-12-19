From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: form `GOFLAGS` from `goFlags`
Date: Thu, 19 Dec 2024 00:33:21 +0000
Message-ID: <359744.rc1890989398@nixpkgs.nixlore.dev>
In-Reply-To: <359744.rc1864973368@nixpkgs.nixlore.dev>
References: <359744@nixpkgs.nixlore.dev> <359744.rc1864973368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359744#discussion_r1890989398
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -209,6 +221,8 @@ in
>      ''
>        runHook preBuild
>  
> +      export GOFLAGS="''${goFlags[*]}"

> I'm trying to look at this from a standpoint where the build script eventually becomes a hook, which wouldn't be able to cleanly enforce using `goFlags` over `GOFLAGS`.

If the "hook" hear means a "setup hook", it can as long as it provides the `buildPhase` and the `checkPhase`.
