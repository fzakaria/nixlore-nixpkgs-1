From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: 'When'
Date: Wed, 15 Nov 2023 00:31:54 +0000
Message-ID: <267474.c1811610737@nixpkgs.nixlore.dev>
In-Reply-To: <267474@nixpkgs.nixlore.dev>
References: <267474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267474#issuecomment-1811610737
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wanted to use the `Makefile` from the repo, you can chose not to override the default `installPhase`

```nix
{ lib
, stdenv
, perl
, which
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

  nativeBuildInputs = [ which ];

  buildInputs = [ perl ];

  makeFlags = [ "prefix=$(out)" ];

  meta = with lib; {
    description = "An extremely simple personal calendar program";
    homepage = "https://www.lightandmatter.com/when/when.html";
    license = licenses.gpl3;
    maintainers = with maintainers; [ ];
    platforms = platforms.linux;
  };
}
```
(`which` is only used inside the `Makefile`, that's why it's in `nativeBuildInputs`)
