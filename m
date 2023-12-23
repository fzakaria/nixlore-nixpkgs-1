From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentabletdriver: 0.6.3.0 -> 0.6.4.0
Date: Sat, 23 Dec 2023 21:39:46 +0000
Message-ID: <276287.c1868374363@nixpkgs.nixlore.dev>
In-Reply-To: <276287@nixpkgs.nixlore.dev>
References: <276287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276287#issuecomment-1868374363
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Pushed some fixes, it seems in my machine for some reason the hash was different (maybe they re-released, maybe GitHub changed the hashes silently like it does sometimes).
> 
> After removing `leaveDotGit = true`, I forgot to invalidate the hash. I feel like since I changed something in `fetchFromGithub`, it should've redownloaded the repo and told me the hashes don't match.

Sadly the fetchers are not really smart, so if you say "this is the hash" and there is something that matches this hash inside your Nix store, Nix will just believe in you.
