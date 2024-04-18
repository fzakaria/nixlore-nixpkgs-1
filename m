From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mednafen refactors
Date: Thu, 18 Apr 2024 15:27:39 +0000
Message-ID: <304942.rc1570974917@nixpkgs.nixlore.dev>
In-Reply-To: <304942.rc1569919097@nixpkgs.nixlore.dev>
References: <304942@nixpkgs.nixlore.dev> <304942.rc1569919097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304942#discussion_r1570974917
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mednafen/package.nix b/pkgs/by-name/me/mednafen/package.nix
> @@ -1,33 +1,39 @@
> [...]
>      hash = "sha256-2j+88Ch3+b4PAov6XRy1npU6QEm5D+fjk4ijOG2fNi4=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  outputs = [ "out" "doc" ];
> +
> +  nativeBuildInputs = [
> +    SDL2

How exactly?

If in the sense of "it works on my machine, so it is not needed", then it is not needed.

If in the sense of "bad with it, worse without it", it is seriously needed.

Among many things, `strictDeps` enforces a cleaner separation of rules and concerns among inputs and phases - a thing that is easily blurred in native compilation but can be very tricky in cross compilation.

https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-reference

https://github.com/NixOS/nixpkgs/issues/178468
