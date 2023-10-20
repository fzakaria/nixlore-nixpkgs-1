From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch flutter 3.13.4
Date: Fri, 20 Oct 2023 13:17:03 +0000
Message-ID: <262188.rc1366963834@nixpkgs.nixlore.dev>
In-Reply-To: <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
References: <262188@nixpkgs.nixlore.dev> <262188.patch.68b79079220d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262188#discussion_r1366963834
X-GitHub-Login: FlafyDev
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

Like @DanTup said. Why do we want the extension to think `<unwrapped>` is the Dart SDK and not `<unwrapped>/bin/cache/dart-sdk`?

Maybe the real issue is that the extension never actually looks inside `<unwrapped>/bin/cache/dart-sdk`?
