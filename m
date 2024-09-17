From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Tue, 17 Sep 2024 16:58:40 +0000
Message-ID: <342365.c2356450191@nixpkgs.nixlore.dev>
In-Reply-To: <342365@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#issuecomment-2356450191
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As discussed elsewhere, I've previously tried getting a package together for this, but this is one of those applications that don't play particularly nicely with NixOS. The game assets are deliberately mutable, and the concept of "version" is muddy.
> 
> Upstream also very strongly suggested that third party builds will just cause headaches and that we should instead suggest using `nix-ld` with their published binaries, which works just fine. My build primarily exists because I wanted to make some downstream changes.

We can add some more checks but at the end of the day these fights always happen. Most commonly you'll see them in fast moving projects like emulators, by having this project be in `by-name` will help fix this issue because any actual code updates could be pulled into nixos unstable as fast as a week with the new auto update and auto merge bots that are working on nixpkgs. You forget the downside of using nixld is we lose all ability to actually debug this project if something goes wrong. For example when I was trying to figure out the card asset urls, no where in any doc or build file does it say the it needs the link followed by a formatter like `{}.jpg`. You would need to use the strings command on the binary to figure that part out. 

We can also add the update url if that helps, I believed the update url meant a "update is available, download here" which would just confuse most users. But if handles that and card assets for example we could add it back.

I believe it's important to remember context here, edopro has open pr's from almost 5 years ago that have gone stale, in contrast nixos's autoupdate pr merger will be able to run laps around the speed required to keep this app up to date without any problems on their dev team. In the worse possible case all a user would have to do is run `nix-build -A edopro` after updating the hashes to build the newest version from git to debug, not have to install all the sdk's and runtimes manually. Packaging would help us, the users of nixos.
