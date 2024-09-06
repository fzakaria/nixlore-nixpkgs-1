From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Fri, 06 Sep 2024 08:03:58 +0000
Message-ID: <321599.rc1746679588@nixpkgs.nixlore.dev>
In-Reply-To: <321599.rc1746575624@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.rc1746575624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1746679588
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  '';
> +
> +  dontAutoPatchelf = true;
> +
> +  postFixup =
> +    lib.optionalString stdenvNoCC.isLinux ''
> +      autoPatchelf $out
> +    ''

I still don't understand _why_ it's this way (isn't `patchElfHook` supposed to be part of `fixupPhase` and executed _before_ `postFixup` hook?), but this workaround works I guess :sweat_smile:
