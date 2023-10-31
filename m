From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Tue, 31 Oct 2023 10:34:35 +0000
Message-ID: <263345.rc1377380983@nixpkgs.nixlore.dev>
In-Reply-To: <263345.patch.5a5db92870a3@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev> <263345.patch.5a5db92870a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#discussion_r1377380983
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
> @@ -69,55 +99,28 @@ let
> [...]
>      dontStrip = args.dontStrip or (dartOutputType == "exe");
> 
> -    passthru = { inherit dartDeps; } // (args.passthru or { });
> +    passAsFile = [ "pubspecLockFile" ];
> +
> +    passthru = {
> +      pubspecLock = pubspecLockData;
> +      generatePubspecLock = generators.generatePubspecLock { inherit pubGetScript; };

`generatePubspecLock` doesn't exists. Was this supposed to be `generatePackageConfig`?

Edit: Fixed, removed
