From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ffmpeg: fix segfault using libx265
Date: Sat, 22 Feb 2025 20:51:04 +0000
Message-ID: <383233.rc1966598688@nixpkgs.nixlore.dev>
In-Reply-To: <383233.rc1966537814@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev> <383233.rc1966537814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233#discussion_r1966598688
X-GitHub-Login: Atemu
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

> should it be allowed to use the external interface in a way that guarantees that the build is broken or insecure?

That's up to the user to decide; this merely implements what they ask it to do.

> The only instance in Nixpkgs where the interface is called without providing `rev` is in `ffmpeg/default.nix`.

I know of at least one instance which is handbrake's ffmpeg. Their usage of this interface is a reason I'd almost slightly prefer applying patches but ugh.

> If some future package uses ffmpeg without providing `rev`, maybe an easy-to-fix build failure is preferred over a broken/insecure build?

No, it's squarely their responsibility to ensure the version they chose (rather than the default we provide) is secure for their purposes IMHO.
