From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Wed, 12 Mar 2025 21:49:18 +0000
Message-ID: <384691.rc1992343711@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc1990311548@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc1990311548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r1992343711
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -121,7 +121,6 @@ let
>          "-D bundled-gsl=OFF"
>          # "-D bundled-renamenoise=OFF" # not packaged in nixpkgs yet
>          "-D update=OFF"
> -        "-D overlay-xcompile=OFF"

I may have misunderstood this? My understanding is, that this is an option for the overlay (which is not built with the client in nix) so it doesn't do anything here? [How do you read their Cmake file where they consume that option?](https://github.com/mumble-voip/mumble/blob/master/overlay_gl/CMakeLists.txt)

I just realized that the commit comment for this commit was wrong (inverted boolean logic, my nemesis) -> fixed that.

Does that resolve this issue for you?
