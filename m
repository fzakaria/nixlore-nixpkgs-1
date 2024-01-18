From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.mitmproxy: fix build, minor cleanups
Date: Thu, 18 Jan 2024 10:12:03 +0000
Message-ID: <281297.rc1457218582@nixpkgs.nixlore.dev>
In-Reply-To: <281297.rc1456533107@nixpkgs.nixlore.dev>
References: <281297@nixpkgs.nixlore.dev> <281297.rc1456533107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281297#discussion_r1457218582
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -136,6 +137,6 @@ buildPythonPackage rec {
>      homepage = "https://mitmproxy.org/";
>      changelog = "https://github.com/mitmproxy/mitmproxy/blob/${version}/CHANGELOG.md";
>      license = licenses.mit;

See here, but it depends on the package and the way it is built, but on this one I believe it is `fromSource` : 
https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance

I also prefer if it is explicitly set than implicitly.

And I also believe this might be relevant : 
> The presence of a particular sourceType in a package’s meta.sourceProvenance list indicates that the package contains some components falling into that category, though the absence of that sourceType does not guarantee the absence of that category of sourceType in the package’s contents. A package with no meta.sourceProvenance set implies it has no known sourceTypes other than fromSource.
