From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 02:18:00 +0000
Message-ID: <326406.rc1675018247@nixpkgs.nixlore.dev>
In-Reply-To: <326406.rc1674948821@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev> <326406.rc1674948821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#discussion_r1675018247
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-12.3/libSystem.nix b/pkgs/os-specific/darwin/apple-sdk-12.3/libSystem.nix
> @@ -0,0 +1,99 @@
> +{
> +  buildPackages,
> +  darwin-stubs,
> +  stdenvNoCC,
> +}:
> +
> +stdenvNoCC.mkDerivation {

It’s copying the files not linking them. Using `runCommandLocal` would require downloading the full set of stubs just to build Libsystem, which is 527 MiB versus just 24 MiB for Libsystem.
