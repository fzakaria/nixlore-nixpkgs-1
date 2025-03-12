From: "bleetube" <bleetube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] albyhub: init at 1.17.1
Date: Wed, 12 Mar 2025 22:53:26 +0000
Message-ID: <368929.c2719301218@nixpkgs.nixlore.dev>
In-Reply-To: <368929@nixpkgs.nixlore.dev>
References: <368929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368929#issuecomment-2719301218
X-GitHub-Login: bleetube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the ofborg build error is a mystery to me. I don't observe it when I run `nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'` locally, but maybe that's because I'm passing my pkgs as the input rather than whatever ofborg uses? I'll wait to see if it happens again after my last force push, and try to do some research if it doesn't build again.

I'm also confused why it would still try to build on darwin even after I set platforms to linux only. (`platforms = [ "x86_64-linux" "aarch64-linux" ];`).
