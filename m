From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages: drop symlinks & split outputs
Date: Wed, 27 Dec 2023 00:13:41 +0000
Message-ID: <276846.c1869835293@nixpkgs.nixlore.dev>
In-Reply-To: <276846@nixpkgs.nixlore.dev>
References: <276846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276846#issuecomment-1869835293
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Symlinks are the main reasons the runtime closure is so huge (CC #260299):
> 
> https://github.com/NixOS/nixpkgs/blob/4848569afdf2bcfeba902a25c799522d2905f73d/pkgs/development/rocm-modules/5/rocblas/default.nix#L152-L154
> 
> We should work out some `propagatedBuildInputs`-based solution and ensure that tools like CMake handle the splayed layouts well.
> 
> I wonder if we could start by just moving the symlinks into a separate, say, `dev` output and hoping that the dependency isn't retained at runtime

Ah I see now.
Hmm, we *could* do each separately behind an ``optionalString`` guard.
