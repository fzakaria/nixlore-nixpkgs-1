From: "blemouzy" <blemouzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gscan2pdf : Build failed (perl5.38.2-gscan2pdf-2.13.3)
Date: Sat, 18 Oct 2025 15:49:44 +0000
Message-ID: <355168.c3418603081@nixpkgs.nixlore.dev>
In-Reply-To: <355168@nixpkgs.nixlore.dev>
References: <355168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355168#issuecomment-3418603081
X-GitHub-Login: blemouzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.2.1-4 version has been indeed removed, but gscan2pdf still won't build with newer versions.

For now, I'm using the following overlay to force 7.1.2-3 version:

```nix
(final: prev: {
  imagemagick = prev.imagemagick.overrideAttrs (old: {
    version = "7.1.2-3";
    src = prev.fetchFromGitHub {
      owner = "ImageMagick";
      repo = "ImageMagick";
      tag = "7.1.2-3";
      hash = "sha256-L4apUdF1VJXSVqWAyjYFG/4qDJoJ0ObmSOpd90kqXsU=";
    };
  });
})
```
