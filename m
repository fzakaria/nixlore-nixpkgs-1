From: "hxtmdev" <hxtmdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xpraWithNvenc
Date: Mon, 16 Dec 2024 22:07:41 +0000
Message-ID: <363390.c2546938380@nixpkgs.nixlore.dev>
In-Reply-To: <363390@nixpkgs.nixlore.dev>
References: <363390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363390#issuecomment-2546938380
X-GitHub-Login: hxtmdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try
```diff
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace xpra/platform/posix/features.py \
       --replace-fail "/usr/bin/xdg-open" "${xdg-utils}/bin/xdg-open"
+
+    patchShebangs fs/bin/build_cuda_kernels.py
   '';
```
