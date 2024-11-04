From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/profiles/minimal: remove programs.ssh.setXAuthLocation
Date: Mon, 04 Nov 2024 02:44:00 +0000
Message-ID: <352311.c2453732998@nixpkgs.nixlore.dev>
In-Reply-To: <352311@nixpkgs.nixlore.dev>
References: <352311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352311#issuecomment-2453732998
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it was just an oversight. Previously it was set without `mkDefault` by `environment.noXLibs` which attempted to enforce the absence of X11 libraries in the system closure, so presumably the hard failure was intentional. Once it became weakened to `mkDefault` [because of my review feedback](https://github.com/NixOS/nixpkgs/pull/341734#discussion_r1770568720), it stopped having any useful effect.
