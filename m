From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmenu: init at 1.2.0
Date: Wed, 03 Apr 2024 14:41:42 +0000
Message-ID: <300096.c2034817293@nixpkgs.nixlore.dev>
In-Reply-To: <300096@nixpkgs.nixlore.dev>
References: <300096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300096#issuecomment-2034817293
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~for those that want to test this: rmenu assumes the config to exist within xdg config dirs. A simple nix-build will not ensure that is the case. For this reason, assuming an existing `result` symlink as created from nix-build, you can use `result/bin/rmenu -c result/etc/xdg/rmenu/config.yaml --theme result/etc/xdg/rmenu/style.css -r drun -r run` to override the config paths that aren't in xdg yet. When installed these paths will exist, but for testing this command is the best there is.
I will have to check the current review, but so far this worked.~~
Edit: Well, current review fixes the need for explicit override here, so that is nice! Means `result/bin/rmenu -r run -r drun` is sufficient.
