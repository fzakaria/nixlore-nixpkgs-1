From: "rbraley" <rbraley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sun, 27 Oct 2024 02:22:24 +0000
Message-ID: <347222.c2439808476@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2439808476
X-GitHub-Login: rbraley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will mention that with my 24GB M2 Macbook Air in nixos on my fork I had to have only the `nix-build -E 'with import <nixpkgs> {}; pkgs.callPackage ./pkgs/by-name/ze/zen-browser-unwrapped/package.nix {}'` running on my machine or the OOM killer decides to kill the build when trying to build gkrust as some other commenters have mentioned. I've tried to make my fork compatible with x86_64 as well, but don't have a way to test it.

I think if we can somehow get a binary cached build in for folks, that would be beneficial as this takes a while to build and is unreliable. It would be ideal if folks didn't need to set up a swap file or something to get this to build reliably. Perhaps there is a way we can exclude the build from being OOM killed?
