From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osm-gps-map: fix library propagation
Date: Tue, 29 Jul 2025 16:41:34 +0000
Message-ID: <402648.c3133279731@nixpkgs.nixlore.dev>
In-Reply-To: <402648@nixpkgs.nixlore.dev>
References: <402648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402648#issuecomment-3133279731
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @LordGrimmauld , thanks for your work on this!


I've been looking into the `libsoup2.4` deprecation issue in the context of `osm-gps-map`, since `libsoup2.4` is now EOL and affected by several CVEs. There's a related discussion going on in [this issue](https://github.com/NixOS/nixpkgs/issues/429268), where we're weighing three options:

1. Patch the current release with [Debian's libsoup3 patch](https://salsa.debian.org/debian/osm-gps-map/-/blob/master/debian/patches/libsoup3.patch) to stay on the stable version
2. Follow upstream’s dev branch and package that version
3. Remain on the current release and accept `libsoup2.4` risks — not ideal due to its EOL status and unresolved vulnerabilities.

I saw that you opened [nzjrs/osm-gps-map#108](https://github.com/nzjrs/osm-gps-map/pull/108) upstream — thank you for continuing to maintain this package! Given your familiarity with this, I’d really appreciate your thoughts on which approach might be more suitable for Nixpkgs right now — especially with the stability concerns raised by users who rely heavily on maps.

Thanks again!
