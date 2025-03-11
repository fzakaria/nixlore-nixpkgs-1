From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opensubdiv: Get building for windows
Date: Tue, 11 Mar 2025 01:45:26 +0000
Message-ID: <290096.rc1988236791@nixpkgs.nixlore.dev>
In-Reply-To: <290096.patch.b9adc054a8d3@nixpkgs.nixlore.dev>
References: <290096@nixpkgs.nixlore.dev> <290096.patch.b9adc054a8d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290096#discussion_r1988236791
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
> @@ -87,11 +87,12 @@ stdenv.mkDerivation rec {
>        "-DNO_TUTORIALS=1"
>        "-DNO_REGRESSION=1"
>        "-DNO_EXAMPLES=1"
> +      "-DNO_DX=1"

Perhaps this since it’s implicitly off on other platforms already?

```suggestion
      (lib.cmakeBool "NO_DX" stdenv.hostPlatform.isWindows)
```
