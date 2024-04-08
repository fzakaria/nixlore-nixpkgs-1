From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fheroes2: set platforms.unix instead of platforms.linux
Date: Mon, 08 Apr 2024 21:07:50 +0000
Message-ID: <302563.c2043644116@nixpkgs.nixlore.dev>
In-Reply-To: <302563@nixpkgs.nixlore.dev>
References: <302563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302563#issuecomment-2043644116
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may confirm that everything works well with 

```
    (pkgs.fheroes2.overrideAttrs (oldAttrs: rec {
      buildInputs = oldAttrs.buildInputs ++ lib.optionals stdenv.isDarwin [ libiconv ];
      meta.platforms = lib.platforms.unix;
    }))
```
