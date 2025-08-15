From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poetry: Cannot use tkinter in a poetry environment
Date: Fri, 15 Aug 2025 13:14:54 +0000
Message-ID: <403518.c3191475259@nixpkgs.nixlore.dev>
In-Reply-To: <403518@nixpkgs.nixlore.dev>
References: <403518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403518#issuecomment-3191475259
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stringang In the posts I made above, I noticed that the python paths in the errors did not match the path of the python full package. I figured it must be some environment/path issue so I checked the paths of pythons in each environment (system, shell, poetry). The system and poetry pythons were the same path, so it was probably likely that poetry was using the system one. I then confirmed it by taking the system python out of the enclosing environment and having poetry regenerate its virtual environment.

Anyway I stopped using poetry (and poetry2nix) because I kept running into random issues. Now I just use nix to read pyproject.toml directly to find dependencies, but without any sort of package locking for non-nix users, even though it's less reproducible in that regard. Example: https://github.com/cromachina/crowpainter/blob/main/flake.nix
