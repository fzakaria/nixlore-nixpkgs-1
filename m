From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rPackages.torch: use binary package for installation
Date: Fri, 02 Aug 2024 21:56:38 +0000
Message-ID: <328980.rc1702357059@nixpkgs.nixlore.dev>
In-Reply-To: <328980.rc1698377506@nixpkgs.nixlore.dev>
References: <328980@nixpkgs.nixlore.dev> <328980.rc1698377506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328980#discussion_r1702357059
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix

> Would a wrapper do the trick? Wrap the binary to use nixglhost ootb?

If wrapping `liblantern` and `libtorch` worked, that sounds fine to me, but I am not sure we should wrap `R` in `nixglhost` by default on NixOS. I don't know whether it would cause any problems, it just seems excessive.

You could have a look at how I patched the binaries over at #273536. The important parts are the various `patchelf` commands and `pkgs.cudaPackages.autoAddOpenGLRunpathHook`.
