From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terminfo: always use buildPlatform's terminfo
Date: Sat, 04 May 2024 21:05:43 +0000
Message-ID: <309108.c2094397126@nixpkgs.nixlore.dev>
In-Reply-To: <309108@nixpkgs.nixlore.dev>
References: <309108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309108#issuecomment-2094397126
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something to note: I initially tried using `pkgs.buildPackages`, but this did not work for the following terminals:
- contour
- rio
- kitty
- alacritty

They were still being cross-compiled. Using `pkgs.pkgsBuildBuild` fixed this issue.
