From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl2-compat: add setup hook and minor fixes
Date: Sun, 09 Mar 2025 09:06:00 +0000
Message-ID: <388079.rc1986258922@nixpkgs.nixlore.dev>
In-Reply-To: <388079.rc1986172999@nixpkgs.nixlore.dev>
References: <388079@nixpkgs.nixlore.dev> <388079.rc1986172999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388079#discussion_r1986258922
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
> @@ -30,7 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      cmake
> -    ninja

I'm a bit surprised, I always thought that ninja is only faster for incremental builds as claimed, e.g., [here](https://david.rothlis.net/ninja-benchmark/). (The article is a bit old though.)

I've benchmarked it for this specific package and ninja is faster by about 2 seconds on my machine:
```sh
$ time (runPhase configurePhase && runPhase buildPhase) # cmake+ninja
real    0m7,871s
user    0m39,559s
sys     0m7,954s
```
```sh
$ time (runPhase configurePhase && runPhase buildPhase) # cmake+make
real    0m9,968s
user    0m37,053s
sys     0m10,434s
```
I'm not sure if this speedup is worth the extra dependency though, especially since CPU time is about the same. (I'm guessing that CPU time is more important for Hydra, is that true?)

What do you think?
