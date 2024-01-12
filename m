From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Fri, 12 Jan 2024 13:38:27 +0000
Message-ID: <279952.c1889231291@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#issuecomment-1889231291
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge with the following patch to the combination of sthis PR and https://github.com/NixOS/nixpkgs/pull/275947:

```diff
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -194,7 +194,7 @@ backendStdenv.mkDerivation (
         # one that is compatible with the rest of nixpkgs, even when
         # nvcc forces us to use an older gcc
         # NB: We don't actually know if this is the right thing to do
-        stdenv.cc.cc.lib
+        backendStdenv.cc.cxxStdlib.solib
       ];
 
     # Picked up by autoPatchelf
```

I get the following build error, which looks very similar to trying to build without the above diff the merge of the two PRs:

[snd.log](https://github.com/NixOS/nixpkgs/files/13919641/snd.log)
