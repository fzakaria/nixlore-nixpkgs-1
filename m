From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Obsidian
Date: Wed, 12 Jun 2024 06:42:44 +0000
Message-ID: <319068.c2162227655@nixpkgs.nixlore.dev>
In-Reply-To: <319068@nixpkgs.nixlore.dev>
References: <319068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319068#issuecomment-2162227655
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For understanding how nix hashes things, the place to start is probably [here](https://nixos.wiki/wiki/Nix_Hash).

> As for what happened I want to check my understanding. Are you saying that the reason it broke was because a change was made to obsidian 1.6.3 which changed the hash, you created this pr with the updated hash about an hour later

exactly; normally people wouldn't push an updated copy of something over an existing version (as opposed to bumping the version number to go with it). idk if you've already looked, but if you open [obsidian's release page for this](https://github.com/obsidianmd/obsidian-releases/releases/tag/v1.6.3) that I linked in my pr, you can see that the linux files were updated more recently than the others.

and, well, I wasn't deliberately fast, I just happened to pick that time to bump my machine up to nixpkgs master, and then ran into the hash mismatch error, and started digging from there; wrong place at the right time 😛 

> and now people on every branch besides nixos-unstable are able to get it (because the binaries haven't been compiled for the new hash yet on nixos-unstable?)

Someone earlier had linked https://nixpk.gs/pr-tracker.html?pr=318699 which shows the unstable ones, but there's also the branches and associated channels for, eg, non-unstable nixos (but I don't think any of those had the bad obsidian hash).
