From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Sun, 26 May 2024 15:39:46 +0000
Message-ID: <303849.c2132263374@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2132263374
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank for doing a very thorough job documenting your work, @wolfgangwalther, but I am a little worried about passing this information. it was originally very intentional that I transformed the ugly/bad `localSystem` and `crossSystem` to other better arguments things in the process of going from `pkgs/top-level/default.nix` -> `pkgs/top-level/stage.nix`.

I think I see why you are doing this, but another way to look at this is that having the other package sets mashed into `stage.nix` like this is --- while convenient --- and architectural abomination. The package sets are are supposed to be intended, and the proper way to get them is just to call nixpkgs with different arguments. Having some convience example calls is fine, but it was a mistake to ever make this part of the package set. `pkgsCross` being bad makes it unsurprising to me that supporting it forces further architectural imperfections. It's "virally" the wrong thing.
