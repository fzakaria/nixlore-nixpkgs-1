From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify pkg.override and drv.overrideAttrs
Date: Tue, 24 Jan 2023 16:16:48 +0000
Message-ID: <295039.c1988794185@nixpkgs.nixlore.dev>
In-Reply-To: <295039@nixpkgs.nixlore.dev>
References: <295039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295039#issuecomment-1988794185
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavHau and I have found an interesting solution to implement this in the experimental `drv-parts`

[Here](https://github.com/DavHau/drv-parts/blob/b4fbd726d926ca15c72b6cbd7ea5a5d7acfb0199/examples/flake-parts/htop/htop.nix#L22) you can see it in action: the `deps` option is exposed to the global sources of packages (ie `pkgs`) by means of a type coercion. Although technically this type coercion does not bring truly new information into the package module, as it is powered by a module argument in the end, but it establishes a pattern that establishes effectively the same indirection that was created by the `callPackage` arguments to the package function.

This avoids the function indirection, which would be hard to override, and it allows everything about the package, including the default dependencies, to be declared in the same file.
