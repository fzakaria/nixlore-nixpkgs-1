From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] dart: Use Nix instead of Pub
Date: Tue, 31 Oct 2023 10:36:57 +0000
Message-ID: <263345.rc1377383655@nixpkgs.nixlore.dev>
In-Reply-To: <263345.patch.5a5db92870a3@nixpkgs.nixlore.dev>
References: <263345@nixpkgs.nixlore.dev> <263345.patch.5a5db92870a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263345#discussion_r1377383655
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/default.nix b/pkgs/build-support/dart/build-dart-application/default.nix
> @@ -1,7 +1,26 @@
> [...]
> +, sourceRoot ? "source"
> +, packageRoot ? (lib.removePrefix "/" (lib.removePrefix "source" sourceRoot))
> +, gitHashes ? { }
> +, sdkSourceBuilders ? { }
> +, customSourceBuilders ? { }
> +
> +, sdkSetupScript ? ""
>  , pubGetScript ? "dart pub get"

is pubGetScript still used somewhere? I guess it can be removed.

Edit: Fixed
