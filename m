From: "hannes-hochreiner" <hannes-hochreiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpng
Date: Sun, 04 Feb 2024 07:25:48 +0000
Message-ID: <278130.c1925609960@nixpkgs.nixlore.dev>
In-Reply-To: <278130@nixpkgs.nixlore.dev>
References: <278130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278130#issuecomment-1925609960
X-GitHub-Login: hannes-hochreiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same problem trying to cross-compile an sd-card image for a Raspberry Pi Zero W. I solved the problem by writing an overlay using the `.tar.gz` packaged sources.

`(final: prev: {libpng = prev.libpng.overrideAttrs ( old: { src = prev.fetchurl {
      url = "mirror://sourceforge/libpng/libpng-1.6.40.tar.gz";
      hash = "sha256-j3ILNjqghoPJvypWMjb0UxOvLFXVQrVIGuF92NGDu0I=";
    };});})`

I have not created a PR making the same changes. However, it should be easy to do.
