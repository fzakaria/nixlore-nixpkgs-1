From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist-electron: 8.9.3 -> 8.10.1
Date: Tue, 28 Nov 2023 02:12:56 +0000
Message-ID: <267602.c1828949986@nixpkgs.nixlore.dev>
In-Reply-To: <267602@nixpkgs.nixlore.dev>
References: <267602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267602#issuecomment-1828949986
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I believe these changes are intended? Because we would like to leave the package name static, so you can easily add this package to ```nixpkgs.config.allowUnfreePredicate``` without breaking changes from every updates. See https://github.com/NixOS/nixpkgs/issues/267508 for more context.

Edit: It looks like ```wrapAppImage``` simply throw away ```pname``` and ```version``` params, leaves ```name``` as the only way (seems to be?) to include version in the derivation path: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix#L59. Not sure if we can preserve both version in the path and keep pname as-is. Any help would be greatly appreciated.
