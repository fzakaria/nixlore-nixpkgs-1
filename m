From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mednafen refactors
Date: Thu, 18 Apr 2024 15:33:52 +0000
Message-ID: <304942.rc1570984595@nixpkgs.nixlore.dev>
In-Reply-To: <304942.rc1569919097@nixpkgs.nixlore.dev>
References: <304942@nixpkgs.nixlore.dev> <304942.rc1569919097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304942#discussion_r1570984595
X-GitHub-Login: RossComputerGuy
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

Understandable, I wasn't aware that this was an issue with `nativeBuildInputs` and `buildInputs`.
