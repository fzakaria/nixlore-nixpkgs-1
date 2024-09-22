From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncmpcpp: 0.9.2 -> 0.10
Date: Sun, 22 Sep 2024 11:28:24 +0000
Message-ID: <343282.rc1770528514@nixpkgs.nixlore.dev>
In-Reply-To: <343282.patch.b0b4b0e15f15@nixpkgs.nixlore.dev>
References: <343282@nixpkgs.nixlore.dev> <343282.patch.b0b4b0e15f15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343282#discussion_r1770528514
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ncmpcpp/default.nix b/pkgs/applications/audio/ncmpcpp/default.nix
> @@ -1,53 +1,86 @@
> [...]
>  
> -  configureFlags = [ "BOOST_LIB_SUFFIX=" ]
> +  configureFlags =
> +    [ "BOOST_LIB_SUFFIX=" ]
>      ++ lib.optional outputsSupport "--enable-outputs"
>      ++ lib.optional visualizerSupport "--enable-visualizer --with-fftw"
>      ++ lib.optional clockSupport "--enable-clock"
>      ++ lib.optional taglibSupport "--with-taglib";

```suggestion
  configureFlags = [
    "BOOST_LIB_SUFFIX="
    (lib.enableFeature outputsSupport "outputs")
    (lib.enableFeature visualizerSupport "enable-visualizer")
    (lib.withFeature visualizerSupport "fftw")
    (lib.enableFeature clockSupport "clock")
    (lib.withFeature taglibSupport "taglib")
  ];
```
