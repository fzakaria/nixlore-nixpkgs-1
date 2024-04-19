From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy LLVM Version Removal
Date: Fri, 19 Apr 2024 03:37:29 +0000
Message-ID: <305146.c2065689424@nixpkgs.nixlore.dev>
In-Reply-To: <305146@nixpkgs.nixlore.dev>
References: <305146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305146#issuecomment-2065689424
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that there are multiple versions of GHC in Nixpkgs but I don't know whether they're maintained to any official capacity. cc @sternenseemann @cdepillabout 

As for maintenance: Would it perhaps be possible to bundle older versions of LLVM into a legacy derivation that is "maintained" (or rather not maintained very much) separately from the primary derivation for modern LLVM? Or simply keep the separate files for the old versions that we currently have and only integrate modern versions into the new generic derivation.  
I don't know how maintenance-intensive the old versions are though. Do they *require* frequent maintenance or could you just declare them as legacy and not improve them in any way other than critical bug fixes? (How often would those be necessary?)

That way we could have a modern and maintainable LLVM drv while those depending on older versions of LLVM could still use the legacy derivations. They wouldn't be improved in any way but they will likely just continue working as they always have.
