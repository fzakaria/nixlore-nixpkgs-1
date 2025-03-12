From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Wed, 12 Mar 2025 21:25:52 +0000
Message-ID: <384691.rc1992318232@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc1990300767@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc1990300767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r1992318232
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -118,7 +116,6 @@ let
>          "-D server=OFF"
>          "-D bundled-celt=ON"
>          "-D bundled-opus=OFF"
> -        "-D bundled-speex=OFF"

That is really strange. I found [this pull request that explicitly removes support for the speed codec](https://github.com/mumble-voip/mumble/pull/5869). Also the [3rd-party folder](https://github.com/mumble-voip/mumble/tree/master/3rdparty) does not contain the speed codec anymore, but only some speex-dsp library.

Actually, they did drop support for the Speex codec, but kept the flag to mean usage of the speex-dsp for ... something. That is actually a different package in nix and a different dependency. :/

I have added that dependency as a new commit and added the option again.
