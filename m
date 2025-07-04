From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Fri, 04 Jul 2025 17:17:37 +0000
Message-ID: <419116.c3036914230@nixpkgs.nixlore.dev>
In-Reply-To: <419116@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#issuecomment-3036914230
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood 
> > Note that I had to describe the unstable package in its entirety because using overrideAttrs with buildDotnetModule wouldn’t work correctly, since it would write the deps.json into the renode directory.
> 
> So even if you override `nugetDeps`, it doesn't use the correct deps file?

Yes, that's correct! Since the `buildDotnetModule` abstraction [remove these attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L214), we can only override the `mkDerivation` default attributes.
