From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debase: init at 2
Date: Fri, 06 Dec 2024 01:54:55 +0000
Message-ID: <318702.rc1872460713@nixpkgs.nixlore.dev>
In-Reply-To: <318702.patch.162acc638ece@nixpkgs.nixlore.dev>
References: <318702@nixpkgs.nixlore.dev> <318702.patch.162acc638ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318702#discussion_r1872460713
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/debase/package.nix b/pkgs/by-name/de/debase/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  makeFlags = [
> +    "ARCHS=${
> +      if stdenv.isx86_64 then
> +        "x86_64"
> +      else if stdenv.isAarch64 then
> +        "arm64"
> +      else
> +        abort "unsupported system: ${stdenv.system}"

FYI don't use abort in nixpkgs unless absolutely needed, use throw instead because that doesn't abort evaluation when evaluating the whole set.

I'll fix it https://www.github.com/NixOS/nixpkgs/pull/341067
