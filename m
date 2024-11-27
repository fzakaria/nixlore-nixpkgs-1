From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: 0.18.2 -> 0.20.2
Date: Wed, 27 Nov 2024 19:29:18 +0000
Message-ID: <358093.rc1861160579@nixpkgs.nixlore.dev>
In-Reply-To: <358093.rc1861138476@nixpkgs.nixlore.dev>
References: <358093@nixpkgs.nixlore.dev> <358093.rc1861138476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358093#discussion_r1861160579
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
> @@ -22,19 +21,15 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-ZyjRe4M6RabSKhKCLa1ed1fsF6dkUt2a1c8C/1E48+M=";
> -  # the crate uses an old rust version (currently 1.76)
> -  # nixpkgs only works with the latest rust (currently 1.80)
> -  # so we patch this
> -  cargoPatches = [ ./rust-version.patch ];
> +  cargoHash = "sha256-CIPjJSoHUAF8tCU4NNclsIViu9hWwmsVYpjvySRqqfc=";

Yeah, but that’s probably just because macOS uses a case‐insensitive filesystem. Usually we do `postFetch` stuff to fix the filenames that differ only in case.

And it’s probably a good idea to try using `useFetchCargoVendor` just in case that helps.
