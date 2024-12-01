From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: form `GOFLAGS` from `goFlags`
Date: Sun, 01 Dec 2024 18:16:01 +0000
Message-ID: <359744.rc1864973368@nixpkgs.nixlore.dev>
In-Reply-To: <359744.patch.8bd0d067dc6d@nixpkgs.nixlore.dev>
References: <359744@nixpkgs.nixlore.dev> <359744.patch.8bd0d067dc6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359744#discussion_r1864973368
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -209,6 +221,8 @@ in
>      ''
>        runHook preBuild
>  
> +      export GOFLAGS="''${goFlags[*]}"

Not sure if we'd want to do it, but we could have `goFlags` be appended to `GOFLAGS` in case it's already set, for some reason.

I'm trying to look at this from a standpoint where the build script eventually becomes a hook, which wouldn't be able to cleanly enforce using `goFlags` over `GOFLAGS`.
