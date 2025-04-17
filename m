From: "chadac" <chadac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Thu, 17 Apr 2025 20:22:37 +0000
Message-ID: <398156.c2813943977@nixpkgs.nixlore.dev>
In-Reply-To: <398156@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156#issuecomment-2813943977
X-GitHub-Login: chadac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I've tracked down the issue in the emacs build. It looks like the way native-comp-driver-options was being patched ended up adding duplicate linker references that caused the compiled `.eln` files to be broken. I've disabled the patch on my commit just to see if other folks would like to test (and to see if it produces a reliable build inside my own dotfiles). Out of curiosity -- it sounds like the duplicate patch could be useful in the short term, but maybe the emacs changes should go into a separate commit or PR? I'm not sure how this will exactly impact non-Darwin systems as well since I've only tested this there.
