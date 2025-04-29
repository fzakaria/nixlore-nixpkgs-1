From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: passthru postExtract option to wrapType2
Date: Tue, 29 Apr 2025 06:39:39 +0000
Message-ID: <399356.c2837644054@nixpkgs.nixlore.dev>
In-Reply-To: <399356@nixpkgs.nixlore.dev>
References: <399356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399356#issuecomment-2837644054
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is wrapType2 going to be deprecated?

Custom builder functions (instead of stdenv.mkDerivation) have become a bit of an anti-pattern, so in that way yes. But nobody bothered to rewrite the appimage stuff into build hooks so far.

At the moment we have these aliases in `pkgs/build-support/appimage/default.nix`, which suggest wrapType2 is the recommended method.

```nix
  extractType1 = extract;
  extractType2 = extract;
  wrapType1 = wrapType2;
```
