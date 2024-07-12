From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 04:40:15 +0000
Message-ID: <326406.rc1675306685@nixpkgs.nixlore.dev>
In-Reply-To: <326406.rc1675099053@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev> <326406.rc1675099053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#discussion_r1675306685
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-12.3/libSystem.nix b/pkgs/os-specific/darwin/apple-sdk-12.3/libSystem.nix
> @@ -0,0 +1,96 @@
> [...]
> +          ${darwin-stubs}/usr/lib/swift/$name.swiftmodule \
> +          ${darwin-stubs}/usr/lib/swift/libswift$name.tbd \
> +          $out/lib/swift
> +      done
> +
> +      for f in $csu; do
> +        from=${darwin-stubs}/usr/lib/$f
> +        if [ -e "$from" ]; then

Not all of the object files in `$csu` may be present.
