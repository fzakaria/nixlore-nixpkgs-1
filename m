From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darktable: missing map view
Date: Mon, 28 Apr 2025 21:05:34 +0000
Message-ID: <402543.c2836643792@nixpkgs.nixlore.dev>
In-Reply-To: <402543@nixpkgs.nixlore.dev>
References: <402543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402543#issuecomment-2836643792
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed the libsoup header is only used in one location:
https://github.com/nzjrs/osm-gps-map/blob/639ea5e02d2cb47cbc15554d61b1ba6b0ee073b6/src/osm-gps-map-widget.c#L137
And this is in a C source file which will never make its way into a dev output in nixpkgs, it'd need to be in a header for that.

Indeed propagation seems to enable the map building - my best guess is, some cmake magic checks whether all requirements are fulfilled before including from pkg-config, which fails if libsoup isn't there.
