From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 16 Sep 2024 21:34:29 +0000
Message-ID: <336824.rc1761992337@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1761208018@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1761208018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1761992337
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix

>  Maybe this will only work when we have Avalonia and its dependencies packaged in nixpkgs.

Yeah, this is a whole thing I started to investigate.  I imagined something along the lines of `pkgs/development/haskell-modules/hackage-packages.nix`, but for nuget.

The fact that almost nothing has real version constraints makes this quite difficult without just forcing everything to bleeding edge.  Then after version-hell, you run into `TargetFramework` hell, where something is being compiled against `netcore1.3`, but newer versions of its dependencies don't support that framework version.

So my hacky attempt at `nuget2nix` was becoming quite a beast, and I was in the middle of trying to figure out how to use the dependency resolution library in the nuget sdk.
