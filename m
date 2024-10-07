From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnetCorePackages.dotnet_{8,9}: ensure build can find the Swift overlay
Date: Mon, 07 Oct 2024 01:23:28 +0000
Message-ID: <346968.c2395716481@nixpkgs.nixlore.dev>
In-Reply-To: <346968@nixpkgs.nixlore.dev>
References: <346968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346968#issuecomment-2395716481
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this meant to fix builds of the dotnet_8/9 packages, or just a particular use of the SDK?  I've been able to build all the SDK tests on darwin, including AOT, so I'm just wondering if there's a way we can get test coverage of the problem.

Also, the targets file fix looks like it might also apply to the binary SDKs.  Should we perhaps be patching those here:

https://github.com/NixOS/nixpkgs/blob/1a53b400e59d0c0c5b287231e4cc65195a0660c4/pkgs/development/compilers/dotnet/patch-nupkgs.nix#L79

or maybe even in `pkgs/build-support/dotnet/fetch-nupkg/overrides.nix`, if it's not needed at restore time?
