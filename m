From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmt: 6.4.0 -> 6.5.0
Date: Thu, 19 Sep 2024 14:31:14 +0000
Message-ID: <340707.c2361165387@nixpkgs.nixlore.dev>
In-Reply-To: <340707@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2361165387
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe someone from the @NixOS/geospatial members can help here? I'm trying to fix the link phase error in `gmt`, which uses `libspatialite`, the error is:
> 
> ```
> /nix/store/d828ccvc2148g7m49hh3mzvyzwpipy46-binutils-2.42/bin/ld: /nix/store/wmlahsm7jjkxi69p0nhil35l63964acn-libspatialite-5.1.0/lib/libspatialite.so.8: undefined reference to `xmlNanoHTTPCleanup@LIBXML2_2.4.30'
> ```

I guess `(libxml2.override { enableHttp = true; })` somewhere required.
