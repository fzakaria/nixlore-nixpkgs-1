From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 24 Dec 2024 02:37:21 +0000
Message-ID: <348390.rc1896306635@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896187347@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896187347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896306635
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnspy/package.nix b/pkgs/by-name/dn/dnspy/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +if (!stdenvNoCC.hostPlatform.isWindows) then
> +  callPackage ./wrapper.nix {
> +    inherit (if is32Bit then pkgsCross.mingw32 else pkgsCross.mingwW64) dnspy;
> +    inherit is32Bit;
> +  }
> +else
> +  let
> +    self = buildDotnetModule {

As we spoke in matrix, this is not a 1:1 translation so you can ignore it.
Up to you if you keep the `self` stuff or use `rec` instead.
