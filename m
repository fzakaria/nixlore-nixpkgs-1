From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 16 Sep 2024 16:39:20 +0000
Message-ID: <336824.rc1761484328@nixpkgs.nixlore.dev>
In-Reply-To: <336824.rc1761208018@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev> <336824.rc1761208018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1761484328
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix

> And having an avalonia package pointing to the latest major would be harmful because when upgrading avalonia to a new major we'd indirectly break a bunch of packages and therefore generating more maintainer churn.

I'm not sure I agree with this.  There are lots of commonly used (library-like) things that maintain multiple major versions and still default to latest (`llvm`, `cudaPackages`, `openssl`, etc).

I also hope we wouldn't inadvertently break anything (at least inside nixpkgs) because it would be caught in review and the upgrader could put some thought into pinning the dependent packages.
