From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: 'When'
Date: Wed, 15 Nov 2023 00:11:33 +0000
Message-ID: <267474.c1811593257@nixpkgs.nixlore.dev>
In-Reply-To: <267474@nixpkgs.nixlore.dev>
References: <267474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267474#issuecomment-1811593257
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I reviewed your derivation, and made some changes:
```nix
{ lib
, stdenv
, perl
, fetchFromBitbucket
}:

stdenv.mkDerivation {
  pname = "when";
  version = "1.1.46";

  src = fetchFromBitbucket {
    owner = "ben-crowell";
    repo = "when";
    rev = "a57ccbd";
    hash = "sha256-uNIU4tsoJBBPj+2rYVvXl+D5f/GB80ox6s2MgxjuJa4=";
  };

  buildInputs = [ perl ];

  installPhase = ''
    mkdir -p $out/bin $out/share/man/man1
    install -m 755 when $out/bin/
    pod2man $out/bin/when $out/share/man/man1/when.1
  '';

  meta = with lib; {
    description = "An extremely simple personal calendar program";
    homepage = "https://www.lightandmatter.com/when/when.html";
    license = licenses.gpl2Only;
    maintainers = with maintainers; [ yourname ];
    platforms = platforms.all;
  };
}
```
The way you were importing `<nixpkgs>` is not allowed inside Nixpkgs itself. A derivation is usually internally called with `pkgs.callPackage`, which will pass in the required things from `pkgs`.

I changed `fetchgit` to `fetchFromBitbucket`, but it's basically the same.

Instead of `sha256` it is recommended to use `hash` most of the time.

I removed the `makeFlags` attribute as you weren't actually using the `Makefile`

In the maintainer list, you should put the identifier of the person, who's going to mainting the derivation inside this repo. If you're not yet in the `maintainers` list you can add yourself in a separate commit into [`maintainer-list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix)

According to the repo, this program should run on anything supporting perl (`platforms.all`)

Also, according to `LINCENSE` in the repo, this should be under the `gpl2` license or whatever license `perl` uses (`artistic1`)
