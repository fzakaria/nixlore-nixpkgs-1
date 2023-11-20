From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 3.7.3 -> 3.8.0
Date: Mon, 20 Nov 2023 19:42:58 +0000
Message-ID: <267990.c1819689886@nixpkgs.nixlore.dev>
In-Reply-To: <267990@nixpkgs.nixlore.dev>
References: <267990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267990#issuecomment-1819689886
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TileDB failures are most probably related to this change:

"""
TileDB driver:

add read/write multidimensional support (requires libtiledb >= 2.15)
TileDBRasterBand::IRasterIO(): use correct band indexing
read/write Int8, Int64 and UInt64
add capability to read arbitrary (i.e. not created by GDAL) 2D/3D dense array (provided it uses uint64 dimension)
Add support for TileDB 2.17
"""

TileDB version in nixpkgs is way too behind - we have 2.8 currently
