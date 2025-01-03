From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: unpin apple-sdk_11 pt 7
Date: Fri, 03 Jan 2025 14:44:52 +0000
Message-ID: <370478.rc1901851475@nixpkgs.nixlore.dev>
In-Reply-To: <370478.patch.cf23ef764779@nixpkgs.nixlore.dev>
References: <370478@nixpkgs.nixlore.dev> <370478.patch.cf23ef764779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370478#discussion_r1901851475
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anvil-editor/package.nix b/pkgs/by-name/an/anvil-editor/package.nix
> @@ -44,23 +41,15 @@ buildGoModule rec {
> [...]
> -        libxkbcommon
> -        vulkan-headers
> -        libGL
> -        xorg.libX11
> -        xorg.libXcursor
> -        xorg.libXfixes
> -      ];
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [

```suggestion
  buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
```
