From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.opensfm: fix build, fixup, add maintainer pbsds
Date: Wed, 14 May 2025 18:55:44 +0000
Message-ID: <406414.rc2089549622@nixpkgs.nixlore.dev>
In-Reply-To: <406414.rc2084871964@nixpkgs.nixlore.dev>
References: <406414@nixpkgs.nixlore.dev> <406414.rc2084871964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406414#discussion_r2089549622
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/0005-fix-numpy-2-test-failures.patch b/pkgs/development/python-modules/opensfm/0005-fix-numpy-2-test-failures.patch
> @@ -0,0 +1,239 @@
> [...]
> +--- a/opensfm/exif.py
> ++++ b/opensfm/exif.py
> +@@ -509,7 +509,7 @@ class EXIF:
> +                     )
> +                 )
> + 
> +-            if np.all(ypr) is not None:
> ++            if np.all(ypr != None):

```python
>>> import numpy as np
>>> np.asarray([None, 1, 2])
array([None, 1, 2], dtype=object)
>>> np.asarray([None, 1, 2]) == None
array([ True, False, False])
```

i have not signed the CLA nor do i intend to.
