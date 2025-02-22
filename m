From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ffmpeg: fix segfault using libx265
Date: Sat, 22 Feb 2025 17:04:27 +0000
Message-ID: <383233.rc1966558420@nixpkgs.nixlore.dev>
In-Reply-To: <383233.rc1966537814@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev> <383233.rc1966537814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233#discussion_r1966558420
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -4,10 +4,10 @@
> [...]
>  , version # ffmpeg ABI version. Also declare this if you're overriding the source.
>  , hash ? "" # hash of the upstream source for the given ABI version
> +, rev ? "" # git revision of the upsteam source
>  , source ? fetchgit {
>      url = "https://git.ffmpeg.org/ffmpeg.git";
> -    rev = "n${version}";
> -    inherit hash;
> +    inherit rev hash;

You're right! But should it be allowed to use the external interface in a way that guarantees that the build is broken or insecure? (Not providig `rev` leads to a broken/insecure `$n{version}$` build.)

The only instance in Nixpkgs where the interface is called without providing `rev` is in `ffmpeg/default.nix`.

If some future package uses ffmpeg without providing `rev`, maybe an easy-to-fix build failure is preferred over a broken/insecure build?
