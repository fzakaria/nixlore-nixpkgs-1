From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: replace use of system touch binary
Date: Sun, 23 Mar 2025 09:03:56 +0000
Message-ID: <392266.rc2009053699@nixpkgs.nixlore.dev>
In-Reply-To: <392266.patch.0b78ea274b37@nixpkgs.nixlore.dev>
References: <392266@nixpkgs.nixlore.dev> <392266.patch.0b78ea274b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392266#discussion_r2009053699
X-GitHub-Login: JohnRTitor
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

```suggestion
        --replace-fail "/usr/bin/touch" "${coreutils}/bin/touch"
```
