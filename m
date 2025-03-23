From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: replace use of system touch binary
Date: Sun, 23 Mar 2025 11:22:58 +0000
Message-ID: <392266.rc2009083450@nixpkgs.nixlore.dev>
In-Reply-To: <392266.rc2009053699@nixpkgs.nixlore.dev>
References: <392266@nixpkgs.nixlore.dev> <392266.rc2009053699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392266#discussion_r2009083450
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
> @@ -95,7 +95,11 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    postPatch =
> -    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
> +    ''
> +      substituteInPlace Libraries/pbxbuild/Sources/Tool/TouchResolver.cpp \
> +        --replace-fail "/usr/bin/touch" "touch"

That also requires changes to the Darwin stdenv bootstrap. The bootstrap currently rebuilds coreutils along with other [`bintoolsPackages`][1] in stage 3, but it would need to be moved to [`sdkPackages`][2] to rebuild it in stage 2 instead along with xcbuild’s other dependencies. Otherwise, I expect the allowed requisites check at the end of the bootstrap to fail with multiple coreutils paths.

Also, that should probably be `lib.getExe' coreutils "touch"`.

[1]: https://github.com/NixOS/nixpkgs/blob/f0077db8d8fd8b67c98baa136e7ce75631827772/pkgs/stdenv/darwin/default.nix#L270-L283
[2]: https://github.com/NixOS/nixpkgs/blob/f0077db8d8fd8b67c98baa136e7ce75631827772/pkgs/stdenv/darwin/default.nix#L316-L327
