From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: mark broken on x86_64-darwin
Date: Sun, 23 Mar 2025 11:16:18 +0000
Message-ID: <392342.rc2009081826@nixpkgs.nixlore.dev>
In-Reply-To: <392342.patch.5376a4d7686d@nixpkgs.nixlore.dev>
References: <392342@nixpkgs.nixlore.dev> <392342.patch.5376a4d7686d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392342#discussion_r2009081826
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
> @@ -259,6 +259,7 @@ buildGoModule rec {
>        juliusfreudenberger
>      ];
>      platforms = platforms.unix;
> +    badPlatforms = [ "x86_64-darwin" ]; # See https://github.com/NixOS/nixpkgs/pull/387339#issuecomment-2745420435
>      # go-libfido2 is broken on platforms with less than 64-bit because it defines an array
>      # which occupies more than 31 bits of address space.
>      broken = stdenv.hostPlatform.parsed.cpu.bits < 64;

```suggestion
    broken = (stdenv.hostPlatform.parsed.cpu.bits < 64) || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
```
