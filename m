From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Fri, 31 Jan 2025 04:56:13 +0000
Message-ID: <377863.rc1936681067@nixpkgs.nixlore.dev>
In-Reply-To: <377863.patch.e04cba723699@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev> <377863.patch.e04cba723699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#discussion_r1936681067
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -336,12 +344,16 @@ let
>            ln -sfT "$target" "$out/$l"
>          done
>  
> +      '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +        # MacOS bundles are not playing well with symlinks that point outside the bundle.

I'm not sure this is entirely true; I was able to make it work (at least it didn't crash) if I "only" copied Resources directory. Which is still huge (80mb) but not as huge as the whole bundle (which is ~270mb). While everything looked like it worked with just Resources copied, I don't know if it's safe. Would be nice if someone with some knowledge on how bundles for MacOS work could confirm that symlinks are even supposed to work.
