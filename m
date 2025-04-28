From: "madeddie" <madeddie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] devbox: 0.14.0 -> 0.14.2
Date: Mon, 28 Apr 2025 21:28:51 +0000
Message-ID: <402615.c2836757014@nixpkgs.nixlore.dev>
In-Reply-To: <402615@nixpkgs.nixlore.dev>
References: <402615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402615#issuecomment-2836757014
X-GitHub-Login: madeddie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found an issue with the build I hadn't run in to before I cleaned out my package cache. The `buildGoModule` function is having trouble with the `go.mod` `tool` section. I see it's been a recent addition to go and it seems the the parser in nixpkgs isn't aware of it yet. I'll see if I can fix it upstream or if I'll add a patch that simply removes this part from go.mod, since it's not required for the build.
