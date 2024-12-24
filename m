From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 24 Dec 2024 01:17:37 +0000
Message-ID: <348390.rc1896259867@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896187347@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896187347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896259867
X-GitHub-Login: js6pak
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

#310373
As for `let self` vs `rec`, I'm not really sure which one I like more tbh.
