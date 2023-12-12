From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] HaskellPackages.PortMidi: fix ALSA plugins load path
Date: Tue, 12 Dec 2023 22:42:11 +0000
Message-ID: <273757.c1852928462@nixpkgs.nixlore.dev>
In-Reply-To: <273757@nixpkgs.nixlore.dev>
References: <273757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273757#issuecomment-1852928462
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like doing something like this has to be a solved problem in nixpkgs and we shouldn’t introduce yet another approach in mkDerivation. Normally environment variables are set by wrappers around binaries if they are required.

I think we really want a solution that works when someone installs a binary via environment.systemPackages = [ pkgs.haskellPackages.foo ]; because our infrastructure is first and foremost for providing working haskell binaries to nixos users.

Maybe we can patch PortMidi to simply inspect its environment and set it correctly if the variable is not set?
