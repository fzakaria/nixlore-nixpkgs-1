From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Mon, 14 Oct 2024 22:50:25 +0000
Message-ID: <305146.c2412469286@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2412469286
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There’s little that uses GHC 8.10 in the Nixpkgs tree and all such packages can probably be dealt with; see https://github.com/NixOS/nixpkgs/issues/346214.

It was discussed by I think @alexfmpe that the LLVM backend doesn’t change much and has very conservative version bounds that are unlikely to be necessary given its use of the textual IR format, i.e. it’s not really that there’s extensive LLVM‐upgrading work being done to increase the bounds in alter versions. I think weakening the upper bound, which is something we do for many dependencies across the tree already, is a reasonable option to consider if we want to continue offering GHC 8.10 to AArch64 users.
