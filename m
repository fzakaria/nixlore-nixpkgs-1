From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ffmpeg: fix segfault using libx265
Date: Sat, 22 Feb 2025 22:37:25 +0000
Message-ID: <383233.rc1966615642@nixpkgs.nixlore.dev>
In-Reply-To: <383233.rc1966537814@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev> <383233.rc1966537814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233#discussion_r1966615642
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

First and foremost, I want to thank you for your time and effort to explain all of this! I am trying to understand how package maintainers are handling vulnerabilities, so I really appreciate your insights.

I agree with your points, but I do want to highlight a few things:
* The interface would still implement what the user asks it to do, as long as `rev` is provided explicitly. The functionality of `ffmpeg/generic.nix` is not restricted. (And of course overriding the `ffmpeg` source as done in ffmpeg-livepeer, jellyfin-ffmpeg, and other packages is also still possible and builds without any problems.)
* You're right that HandBrake is not providing `rev`, but your proposed change would not set it to `"n${version}"` either. (We have `rev == v7.rev` as its value is already set by `ffmpeg_7-full`. So what happens for HandBrake is that `if rev != null then rev else "n${version}"` evaluates to `rev=rev`, which is also what `inherit rev` would do.)
* If you really want `ffmpeg/generic.nix` to support insecure/broken `n${version}` builds, then your proposed change would not be sufficient. The n7.1 build fails without `./fix-fate-ffmpeg-spec-disposition-7.1.patch`, which I removed because `release/7.1` no longer needs it.

Having said this, I think we all agree that there are no good solutions here, just different levels of headache because ffmpeg upstream is apparently fixing serious bugs without bumping version numbers...
