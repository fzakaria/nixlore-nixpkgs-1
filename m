From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aegisub: 3.3.3 -> feature_11
Date: Fri, 05 Apr 2024 03:41:37 +0000
Message-ID: <301606.rc1552781700@nixpkgs.nixlore.dev>
In-Reply-To: <301606.patch.e696d45c4d9b@nixpkgs.nixlore.dev>
References: <301606@nixpkgs.nixlore.dev> <301606.patch.e696d45c4d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301606#discussion_r1552781700
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/aegisub/default.nix b/pkgs/applications/video/aegisub/default.nix
> @@ -2,162 +2,214 @@
> [...]
> +    ++ optional pulseaudioSupport libpulseaudio
> +    ++ optional spellcheckSupport hunspell;
> +
> +  env = {
> +    BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
> +    BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";
> +    NIX_CFLAGS_COMPILE = "-I${luajit52}/include";
> +    NIX_CFLAGS_LINK = "-L${luajit52}/lib";

Does `NIX_LDFLAGS` work? `NIX_CFLAGS_LINK` is somewhat undocumented.
