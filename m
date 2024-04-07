From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: treewide: use stdenv's {configure,c?make}Flags instead of hooks
Date: Sun, 07 Apr 2024 18:18:12 +0000
Message-ID: <302314.c2041550902@nixpkgs.nixlore.dev>
In-Reply-To: <302314@nixpkgs.nixlore.dev>
References: <302314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302314#issuecomment-2041550902
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isnt this only valid in `makeFlags` as make expands them internally?

It is indeed invalid if `configurePhase` has a check on the path, but I don't expect that to happen over `datadir`, `mandir`, or others that are only useful in `installPhase`.

> I am wondering which case would be considered best practice here?

I'd prefer `${placeholder "out"}`.
