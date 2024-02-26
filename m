From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: Add LERC support
Date: Mon, 26 Feb 2024 18:58:49 +0000
Message-ID: <290556.rc1503147487@nixpkgs.nixlore.dev>
In-Reply-To: <290556.rc1502432036@nixpkgs.nixlore.dev>
References: <290556@nixpkgs.nixlore.dev> <290556.rc1502432036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290556#discussion_r1503147487
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
> @@ -63,6 +64,7 @@ stdenv.mkDerivation rec {
>  
>    # TODO: opengl support (bogus configure detection)
>    propagatedBuildInputs = [
> +    lerc

I assumed that since all the other libraries were already propagated, this one would have to be. It took a long time to build `libtiff.passthru.tests`, and it worked, so I didn't try anything else.

As for which libraries need propagating, why would any of them need to be? I can try changing the whole list to `buildInputs`.
