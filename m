From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuist: init at 4.38.2
Date: Mon, 30 Dec 2024 13:18:18 +0000
Message-ID: <369050.rc1899538829@nixpkgs.nixlore.dev>
In-Reply-To: <369050.rc1899205927@nixpkgs.nixlore.dev>
References: <369050@nixpkgs.nixlore.dev> <369050.rc1899205927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369050#discussion_r1899538829
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuist/package.nix b/pkgs/by-name/tu/tuist/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "tuist";
> +  version = "4.38.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/tuist/tuist/releases/download/${finalAttrs.version}/tuist.zip";

Tuist needs [Swift 5.10](https://github.com/tuist/tuist/blob/7250ff3bac2969e20385b78606e3e9128483298f/Package.swift#L1), [nixpkgs is at 5.8](https://github.com/NixOS/nixpkgs/blob/88195a94f390381c6afcdaa933c2f6ff93959cb4/pkgs/development/compilers/swift/sources.nix#L8)

Seems like Swift update isn't going to be simple: https://github.com/NixOS/nixpkgs/issues/297655#issuecomment-2020793321
