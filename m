From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling Steam with `programs.steam.enable` now fails due to path collision in `environment.systemPackages`
Date: Tue, 27 Aug 2024 20:12:37 +0000
Message-ID: <337768.c2313422932@nixpkgs.nixlore.dev>
In-Reply-To: <337768@nixpkgs.nixlore.dev>
References: <337768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337768#issuecomment-2313422932
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not how you enable udev rules.
You enable them by adding packages to `services.udev.packages`.
Adding packages to `environment.systemPackages` links in paths that are listed in `environment.pathsToLink`, which is a different mechanism.
