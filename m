From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet: use unpacked packages in store
Date: Tue, 16 Jul 2024 19:54:32 +0000
Message-ID: <327651.rc1679994782@nixpkgs.nixlore.dev>
In-Reply-To: <327651.rc1679987598@nixpkgs.nixlore.dev>
References: <327651@nixpkgs.nixlore.dev> <327651.rc1679987598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327651#discussion_r1679994782
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/install-nupkgs-hook.nix b/pkgs/development/compilers/dotnet/install-nupkgs-hook.nix

I should have left that out for now, but I'd like to generalise the handling of nupkg files.  Something like:

installPhase -> `dotnet pack`
preFixup -> unpack
postFixup -> pack

so then anything done to the packages in `fixupPhase` would be reflected in the unpacked output package and also the corresponding .nupkg, if that's required.
