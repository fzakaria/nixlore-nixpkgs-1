From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installed llvmPackages.libcxxClang is not able to find it's own C++ lib
Date: Fri, 31 Jan 2025 09:48:32 +0000
Message-ID: <365325.c2626786502@nixpkgs.nixlore.dev>
In-Reply-To: <365325@nixpkgs.nixlore.dev>
References: <365325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365325#issuecomment-2626786502
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a general issue with nixpkgs compilers; to what extent can they be expected to work (and provide dependencies) without being in a stdenv? (or otherwise running the hooks).

I agree it would be nice if this did work, compiler development as one obvious use case.

The obvious 'fix' would be to push the link definitions into the compiler wrappers rather than having them specified as extraBuildInputs (or similar). Does anyone know the full consequences of that?

cc @emilazy @Ericson2314 @RossComputerGuy
