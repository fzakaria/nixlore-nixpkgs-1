From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.opensfm: unbreak the builds
Date: Mon, 25 Dec 2023 21:57:00 +0000
Message-ID: <274860.rc1436157878@nixpkgs.nixlore.dev>
In-Reply-To: <274860.patch.e326909cf3b4@nixpkgs.nixlore.dev>
References: <274860@nixpkgs.nixlore.dev> <274860.patch.e326909cf3b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274860#discussion_r1436157878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -472,7 +472,12 @@ effectiveStdenv.mkDerivation {
>    postInstall = ''
>      sed -i "s|{exec_prefix}/$out|{exec_prefix}|;s|{prefix}/$out|{prefix}|" \
>        "$out/lib/pkgconfig/opencv4.pc"
> -    mkdir $cxxdev
> +    mkdir "$cxxdev"
> +  ''
> +  # Temporary fix for https://github.com/NixOS/nixpkgs/issues/276691

```suggestion
  # fix deps not progagating from opencv4.cxxdev if cuda is disabled
  # see https://github.com/NixOS/nixpkgs/issues/276691
```
it is always nice to know what the issue is about without needing to visit it
