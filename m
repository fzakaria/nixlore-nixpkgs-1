From: "gesker" <gesker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: version 0.39.1 fails to build on aarch64-darwin (Darwin with Home-Manager)
Date: Sun, 09 Mar 2025 03:09:52 +0000
Message-ID: <388020.c2708644703@nixpkgs.nixlore.dev>
In-Reply-To: <388020@nixpkgs.nixlore.dev>
References: <388020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388020#issuecomment-2708644703
X-GitHub-Login: gesker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rverma-sf I just sort of brute forced it to get it going.

1. I disabled kitty via `programs.kitty.enable = false;`
2. Did a rebuild.
3. Commented out **ALL** environment variables that I set myself... meaning environment variables I set via `config.environment.variables` and `programs.zsh.sessionVariables`.
4. Did a rebuild again.
5. I re-enabled kitty via `programs.kitty.enable = true;`
6. Did a rebuild.
7. The kitty build was then successful.
8. Finally I re-added/un-commented my environment variables and re-built a final time.

It was not a pretty workaround but kitty did build and I could get back to work.

`nproc` in my `MAKEFLAGS` was NOT set to `/etc/profiles/per-user/gesker/bin/nproc` but simply `nproc`. 

Interestingly, environment variables set using the `export` command directly in the shell did not seem to cause a problem **but** environment variables set in my nix-darwin/home-manager config did but I have not researched that directly.

With your config maybe start one or two at a time if commenting them ALL out at once isn't an option. I did notice that your `FZF_` variables, like my `MAKEFLAGS` variable, call binaries in order to set the appropriate values. 

That is just a guess, of course. 

This is the first time I can recall a build of a package failing because of the shell variables set elsewhere in my config. It has probably been a year or two since I've edited the environment variables in my nix-darwin/home-manager config.

Finally, I'm not sure if this data point is relevant but I'll mention just to be complete... I use the same home-manager config as a module both NixOS and nix-darwin -- all of my machines are in the same overall nix config. I did not see the same behavior on NixOS. 

I hope that is enough to get you going.
