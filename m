From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: symbola
Date: Wed, 16 Jul 2025 02:29:38 +0000
Message-ID: <425166.c3076509112@nixpkgs.nixlore.dev>
In-Reply-To: <425166@nixpkgs.nixlore.dev>
References: <425166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425166#issuecomment-3076509112
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This overlay fixes the problem for all of the fonts:

```nix
final: prev:

let
  fonts = {
    aegan = {
      file = "Aegean.zip";
      hash = "sha256-3HmCqCMZLN6zF1N/EirQOPnHKTGHoc4aHKoZxFYTB34=";
    };
    aegyptus = {
      file = "Aegyptus.zip";
      hash = "sha256-SSAK707xhpsUTq8tSBcrzNGunCYad58amtCqAWuevnY=";
    };
    akkadian = {
      file = "Akkadian.zip";
      hash = "sha256-wXiDYyfujAs6fklOCqXq7Ms7wP5RbPlpNVwkUy7CV4k=";
    };
    assyrian = {
      file = "Assyrian.zip";
      hash = "sha256-CZj1sc89OexQ0INb7pbEu5GfE/w2E5JmhjT8cosoLSg=";
    };
    eemusic = {
      file = "EEMusic.zip";
      hash = "sha256-LxOcQOPEImw0wosxJotbOJRbe0qlK5dR+kazuhm99Kg=";
    };
    maya = {
      file = "Maya%20Hieroglyphs.zip";
      hash = "sha256-PAwF1lGqm6XVf4NQCA8AFLGU40N0Xsn5Q8x9ikHJDhY=";
    };
    symbola = {
      file = "Symbola.zip";
      hash = "sha256-TsHWmzkEyMa8JOZDyjvk7PDhm239oH/FNllizNFf398=";
    };
    textfonts = {
      file = "Textfonts.zip";
      hash = "sha256-7S3NiiyDvyYoDrLPt2z3P9bEEFOEZACv2sIHG1Tn6yI=";
    };
    unidings = {
      file = "Unidings.zip";
      hash = "sha256-WUY+Ylphep6WuzqLQ3Owv+vK5Yuu/aAkn4GOFXL0uQY=";
    };
  };
in
prev.lib.attrsets.mapAttrs (name: drv:
  drv.overrideAttrs (old: {
    src = prev.fetchzip {
      url = "https://web.archive.org/web/20221006174450/https://dn-works.com/wp-content/uploads/2020/UFAS-Fonts/${fonts.${name}.file}";
      stripRoot = false;
      inherit (fonts.${name}) hash;
    };
  }))
{
  inherit (prev)
    aegyptus
    akkadian
    assyrian
    eemusic
    maya
    symbola
    textfonts
    unidings
    ;
}
```

The fix in nixpkgs is much simpler, though — just one line. I'll submit a PR for that.
