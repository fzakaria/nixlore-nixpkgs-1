From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documenso cannot be started on NixOS
Date: Mon, 29 Jan 2024 00:34:14 +0000
Message-ID: <284354.c1913782977@nixpkgs.nixlore.dev>
In-Reply-To: <284354@nixpkgs.nixlore.dev>
References: <284354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284354#issuecomment-1913782977
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, setting it in the package, since it's immutable, would usually mean rebuilding the package each time config changes I imagine. Although, for now, I've just been trying to figure out how to get it working in the first place. I am not exactly sure at what point the NPM bootstrapping process injects the environment in, or how -- and I don't even know if it's literal environment variables or something else. I've _assuming_ they can be set via literal environment, but I didn't want to act on that assumption in case it turned out to be wrong. :P I was just playing around to see if I could start with a working state, and then have something to compare to my broken state to hint as to what's going wrong.

(It's also notable that there are some oddities -- like, if I recall properly, the Wordpress package does bake the config.php in with the package. I was actually considering making a PR to have that be a symlink to a data directory, which is then optionally either separately managed by a different, smaller package -- or managed imperatively if the user likes to roll that way.)
