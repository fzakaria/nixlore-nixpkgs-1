From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 06:04:50 +0000
Message-ID: <307880.rc1667310799@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667252597@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667252597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667310799
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +
> +  # ld64 needs CrashReporterClient.h, which is hard to find, but WebKit2 has it.
> +  # Fetch it directly because the Darwin stdenv bootstrap can’t depend on fetchgit.
> +  crashreporter_h = fetchurl {
> +    url = "https://raw.githubusercontent.com/apple-oss-distributions/WebKit2/WebKit2-7605.1.33.0.2/Platform/spi/Cocoa/CrashReporterClientSPI.h";
> +    hash = "sha256-0ybVcwHuGEdThv0PPjYQc3SW0YVOyrM3/L9zG/l1Vtk=";
> +  };
> +  # First version with all the required definitions

I wanted to avoid depending on xnu, particularly for private headers. It also makes things easier for Linux if it doesn’t have to deal with Darwin SDKs if possible.
