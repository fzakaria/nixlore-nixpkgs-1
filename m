From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnuradio3_8: fix build
Date: Fri, 18 Oct 2024 08:50:46 +0000
Message-ID: <348477.rc1806133403@nixpkgs.nixlore.dev>
In-Reply-To: <348477.patch.26fe643ad8df@nixpkgs.nixlore.dev>
References: <348477@nixpkgs.nixlore.dev> <348477.patch.26fe643ad8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348477#discussion_r1806133403
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gnuradio/3.8.nix b/pkgs/applications/radio/gnuradio/3.8.nix
> @@ -268,7 +268,7 @@ stdenv.mkDerivation (finalAttrs: (shared // {
>    } // lib.optionalAttrs (hasFeature "gr-uhd") {
>      inherit uhd;
>    } // lib.optionalAttrs (hasFeature "gr-qtgui") {
> -    inherit (libsForQt5) qwt;
> +    inherit (libsForQt5) qwt6_1;

```suggestion
    qwt = qwt6_1;
```
