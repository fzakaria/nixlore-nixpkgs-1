From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 03:35:11 +0000
Message-ID: <326406.rc1675099053@nixpkgs.nixlore.dev>
In-Reply-To: <326406.patch.1542e50e600e@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev> <326406.patch.1542e50e600e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#discussion_r1675099053
X-GitHub-Login: paparodeo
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

this conditional seems like it can get dropped.
