From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: 2023-04-14 -> 2023-11-27 (JDK 21)
Date: Tue, 12 Dec 2023 05:33:04 +0000
Message-ID: <271127.rc1423422623@nixpkgs.nixlore.dev>
In-Reply-To: <271127.rc1422933462@nixpkgs.nixlore.dev>
References: <271127@nixpkgs.nixlore.dev> <271127.rc1422933462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271127#discussion_r1423422623
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jextract/default.nix b/pkgs/development/tools/java/jextract/default.nix
> @@ -38,13 +38,13 @@ in
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "openjdk";
>      repo = "jextract";
> -    rev = "cf3afe9ca71592c8ebb32f219707285dd1d5b28a";
> -    hash = "sha256-8qRD1Xg39vxtFAdguD8XvkQ8u7YzFU55MhyyJozVffo=";
> +    rev = "a3c3644580a5144840de341e7c1cbf7dc4de3206"; # Tweak build for JDK 21
> +    hash = "sha256-0Z8IskIF9GT3Y+Pah2G+TvCVGBK6++/1ctirv8ZsGBA=";

I chose `a3c3644580a5144840de341e7c1cbf7dc4de3206` (`# Tweak build for JDK 21`) because it corresponds with the `jextract` binary released [on jdk.java.net](https://jdk.java.net/jextract/).

The hash you are suggesting (https://github.com/openjdk/jextract/commit/f8d229775e8260d4bebf21525b3151b9fff128ae) has a fix for a Windows test and a fix for one of the code samples so does not affect the `jextract` binary in any way, but certainly would do no harm.

There is also this commit https://github.com/openjdk/jextract/commit/8730fcf05c229d035b0db52ee6bd82622e9d03e9 (on `master`) that seems to have some actual fixes.

I'd be happy with any of those three commits. @SharzyL what do you suggest?
