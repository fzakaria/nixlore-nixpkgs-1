From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wesnoth: fix darwin and LLVM 19 compatibility
Date: Sun, 27 Apr 2025 12:40:39 +0000
Message-ID: <381227.c2833439849@nixpkgs.nixlore.dev>
In-Reply-To: <381227@nixpkgs.nixlore.dev>
References: <381227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381227#issuecomment-2833439849
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Looks good to me. I did notice that this won't support `nix run`, and I have seen some macOS app PRs recently that add a little shim in `$out/bin` that launches the app. Up to you whether you want to include one or not — I suspect that it's rare for anyone to try to `nix run` this package anyway
> > 
> > 
> > That's a good idea, it might not be the most frequent way to access it but is nice for quickly trying out an app without installing it. I originally wanted to symlink the app's MacOS dir to bin, but that's not sufficient for the binary to locate the app bundle.
> 
> I think the approach that would work is a script that runs `open -na "$(realpath "$out/Applications/The Battle for Wesnoth.app")"`

Added, but without the realpath as the app bundle itself is no symlink
