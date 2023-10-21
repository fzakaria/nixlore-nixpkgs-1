From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Sat, 21 Oct 2023 09:50:12 +0000
Message-ID: <262188.rc1367698859@nixpkgs.nixlore.dev>
In-Reply-To: <262188.rc1366963834@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev> <262188.rc1366963834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#discussion_r1367698859
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -83,6 +83,11 @@ let
>          cp -r . $out
>          ln -sf ${dart} $out/bin/cache/dart-sdk
>  
> +        # Dart VSCode plugin specifically look for the following file in: 
> +        # ${dart}/bin/snapshots/analysis_server.dart.snapshot
> +        # https://github.com/Dart-Code/Dart-Code/blob/9d852c8a6a2ac1aa99c7b5e8e9b60840329e4f3c/src/extension/sdk/utils.ts#L507
> +        ln -sf $out/bin/cache/dart-sdk/bin/snapshots $out/bin/snapshots

To my understanding, this is indeed an upstream bug. I don't think we should be fixing it here.
