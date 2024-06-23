From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-swift: init at 1.28.2
Date: Sun, 23 Jun 2024 13:48:35 +0000
Message-ID: <321607.rc1650080659@nixpkgs.nixlore.dev>
In-Reply-To: <321607.patch.8cd0099261fc@nixpkgs.nixlore.dev>
References: <321607@nixpkgs.nixlore.dev> <321607.patch.8cd0099261fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321607#discussion_r1650080659
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protoc-gen-swift/package.nix b/pkgs/by-name/pr/protoc-gen-swift/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  swiftpm,
> +  swiftPackages,
> +  nix-update-script,
> +}:
> +let
> +  inherit (swiftPackages) Foundation;
> +in
> +stdenv.mkDerivation rec {

Use of `finalAttrs` is preferred over `rec`. Note that this suggestions requires the newly open parentheses to be closed at the end of the file.
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
