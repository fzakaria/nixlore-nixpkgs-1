From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: kaldi: fix build
Date: Fri, 23 May 2025 15:22:07 +0000
Message-ID: <410200.c2904799452@nixpkgs.nixlore.dev>
In-Reply-To: <410200@nixpkgs.nixlore.dev>
References: <410200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410200#issuecomment-2904799452
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When compiling OpenFST (a Kaldi dependency) with GCC13, numerous warnings occur, such as: `warning: expected 'template' keyword before dependent template name`.
> 
> However, with GCC14, these warnings escalate to errors, causing the build to fail. Consequently, the Kaldi package is no longer building with versions >25.05, as the standard environment (stdenv) now relies on GCC14.

New compilers tend to build more optimized and more correct binary code, so it may not be appropriate to return to the old compiler because of stricter inspections. The best way here is to correct these errors, submit patch upstream, or extract patches from existing commits. A less good but working way is to surppress errors with `Wno-error=`.



> Building with gcc13Stdenv however still fails with:
> 
> ```
> > ERROR: noBrokenSymlinks: found 40 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
> ```
> 
> Looks like this is related to #370750

The PR is adding the check, aiming to let you know there are broken symlinks. Instead of figuring out why there are dangling symlinks, you disabled the check. Why?
