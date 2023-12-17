From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aacgain: Use vendored version of `faad2`
Date: Sun, 17 Dec 2023 02:02:00 +0000
Message-ID: <274745.rc1428986326@nixpkgs.nixlore.dev>
In-Reply-To: <274745.rc1428975868@nixpkgs.nixlore.dev>
References: <274745@nixpkgs.nixlore.dev> <274745.rc1428975868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274745#discussion_r1428986326
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/aacgain/default.nix b/pkgs/applications/audio/aacgain/default.nix
> @@ -1,27 +1,26 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "aacgain";
>    version = "2.0.0";
>  
> -  src = fetchFromGitHub {
> -    owner = "dgilman";
> -    repo = pname;
> +  src = fetchgit {

I didn't, thanks for the hint! I assumed the invocation with `fetchSubmodules = true;` would have to result in an entirely new derivation anyway (as `fetchFromGitHub` should then switch to `fetchgit` internally), but that seems to indeed have been the issue. I guess there's some optimization that relies entirely on the specified hash? TIL.

I force pushed a smaller change accordingly, c.f. a2ce9baea0797604fd6e0a5fa23540aacb76306f
