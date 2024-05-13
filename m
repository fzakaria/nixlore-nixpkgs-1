From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ryzen-monitor-ng: excise (obsolete) binaries from upstream source
Date: Mon, 13 May 2024 09:57:06 +0000
Message-ID: <310507.rc1598206227@nixpkgs.nixlore.dev>
In-Reply-To: <310507.patch.6b987b797186@nixpkgs.nixlore.dev>
References: <310507@nixpkgs.nixlore.dev> <310507.patch.6b987b797186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310507#discussion_r1598206227
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryzen-monitor-ng/package.nix b/pkgs/by-name/ry/ryzen-monitor-ng/package.nix
> @@ -14,13 +14,14 @@ stdenv.mkDerivation {
> [...]
>    preBuild = ''
>      rm src/ryzen_monitor
> +    make clean
>    '';
>  
> -  makeTargets = [ "clean" "install" ];
> -
>    installPhase = ''

Not this PR's code, but upstream's `Makefile` can deal with the installation, if one sets
```nix
makeFlags = [
  "DESTDIR=${placeholder "out"}"
  "PREFIX="
];
```
