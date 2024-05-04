From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cve-bin-util: 3.2 -> 3.3
Date: Sat, 04 May 2024 02:07:36 +0000
Message-ID: <308858.rc1589853964@nixpkgs.nixlore.dev>
In-Reply-To: <308858.patch.8cf964efcdf3@nixpkgs.nixlore.dev>
References: <308858@nixpkgs.nixlore.dev> <308858.patch.8cf964efcdf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308858#discussion_r1589853964
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
> @@ -100,7 +56,11 @@ buildPythonApplication rec {
>  
>    propagatedBuildInputs = [

I doubt that many of these have to be here, only python deps have to be here.

The pip in `propagatedNativeBuildInputs` should be in `nativeBuildInputs` and `propagatedBuildInputs` if it's needed during build and runtime 
> https://github.com/NixOS/nixpkgs/pull/210230
> Adding pip as a propagated dependency for the python checker. Especially useful is the newly added --export flag.
