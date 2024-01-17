From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tree-wide: build with openexr 3
Date: Wed, 17 Jan 2024 09:38:38 +0000
Message-ID: <279949.c1895435671@nixpkgs.nixlore.dev>
In-Reply-To: <279949@nixpkgs.nixlore.dev>
References: <279949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279949#issuecomment-1895435671
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

openimageio:
> -- Found OpenEXR 3.2.1 

blender:
> -- Found OpenEXR: /nix/store/721pz2dr9xqnlzfc6qk6fwlfsc3npj3i-openexr-3.2.1/...

alembic:
> -- Found OpenEXR: /nix/store/721pz2dr9xqnlzfc6qk6fwlfsc3npj3i-openexr-3.2.1/lib/libIex-3_2.so;/nix/store/721pz2dr9xqnlzfc6qk6fwlfsc3npj3i-openexr-3.2.1/lib/libOpenEXR-

osl:
> -- Found OpenEXR 3.2.1 

openvdb
N/A - was not picking up OpenEXR before this change

prusa-slicer:
N/A  - does not depend on OpenEXR directly  - change was because of openvdb

python3.pkgs.openusd:
Does not print anything, but if it does not have imath or openexr then it prints:
```
-- Could NOT find Imath (missing: Imath_DIR)
-- Imath not found. Looking for OpenEXR instead.
  Could NOT find OpenEXR (missing: OPENEXR_LIBRARIES)
```
So we know it picks it up
