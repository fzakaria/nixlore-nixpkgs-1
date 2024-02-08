From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xcbeautify: init at 1.4.0
Date: Thu, 08 Feb 2024 22:34:21 +0000
Message-ID: <286284.rc1483666980@nixpkgs.nixlore.dev>
In-Reply-To: <286284.patch.fb5603461839@nixpkgs.nixlore.dev>
References: <286284@nixpkgs.nixlore.dev> <286284.patch.fb5603461839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286284#discussion_r1483666980
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xc/xcbeautify/package.nix b/pkgs/by-name/xc/xcbeautify/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "xcbeautify";
> +  version = "1.4.0";
> +  arch = if stdenv.hostPlatform.isAarch64 then "arm64" else "x86_64";
> +
> +  src = fetchurl {
> +    url = "https://github.com/cpisciotta/xcbeautify/releases/download/${version}/xcbeautify-${version}-${arch}-apple-macosx.zip";
> +    sha256 = getAttr arch {

```suggestion
  src = fetchurl {
    url = "https://github.com/cpisciotta/xcbeautify/releases/download/${version}/xcbeautify-${version}-${stdenv.hostPlatform.darwinArch}-apple-macosx.zip";
    sha256 = lib.getAttr stdenv.hostPlatform.darwinArch {
```

`stdenv.hostPlatform.darwinArch` matches the format you need.
