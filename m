From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtiff: don't propagate unnecessary build inputs
Date: Sun, 03 Mar 2024 20:26:35 +0000
Message-ID: <292568.c1975299579@nixpkgs.nixlore.dev>
In-Reply-To: <292568@nixpkgs.nixlore.dev>
References: <292568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292568#issuecomment-1975299579
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I look at the `.pc` file, I think that static builds are at most risk here:
```
Libs: -L${libdir} -ltiff
Libs.private: -llzma -ljpeg -ldeflate -lz -lm 
Cflags: -I${includedir}
Requires.private: liblzma libjpeg libdeflate zlib 
```
