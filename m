From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Thu, 31 Oct 2024 22:57:41 +0000
Message-ID: <352621.rc1825262858@nixpkgs.nixlore.dev>
In-Reply-To: <352621.patch.af9131fa6de1@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev> <352621.patch.af9131fa6de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#discussion_r1825262858
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yabai/package.nix b/pkgs/by-name/ya/yabai/package.nix
> @@ -14,34 +12,33 @@
> [...]
> -    [ installShellFiles ]
> -    ++ lib.optionals stdenv.hostPlatform.isx86_64 [
> -      xcodebuild
> -      xxd
> -    ];
> +  nativeBuildInputs = [
> +    installShellFiles
> +    xcodebuild

nit: maybe `xcbuild` rather than the alias
