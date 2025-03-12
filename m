From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Wed, 12 Mar 2025 21:03:01 +0000
Message-ID: <384691.rc1992287995@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc1990290127@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc1990290127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r1992287995
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
> @@ -114,6 +114,7 @@ let
>          "-D bundled-opus=OFF"
>          "-D bundled-speex=OFF"
>          "-D bundle-qt-translations=OFF"
> +        # "-D bundled-renamenoise=OFF" # not packaged in nixpkgs yet

As far as I understand the mumble source, they have [the renamenoise library vendored as a git submodule](https://github.com/mumble-voip/mumble/tree/master/3rdparty), and use that by default. This is actually a fork of the [RNNoise Library that the Mumble project maintains themselves](https://github.com/mumble-voip/ReNameNoise).

So I'm not sure I understand your comment about mumble switching back to upstream?

I wanted to document that this flag is available, but not usable yet because the library is not yet packaged in nixpkgs. Why don't you like it? I thought this nicely helps a future maintainer to realize that he can now use that nix included library when it ever gets packaged.
