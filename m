From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators.toPlist: escape XML syntax in strings & keys
Date: Sat, 16 Nov 2024 16:44:13 +0000
Message-ID: <356502.c2480659293@nixpkgs.nixlore.dev>
In-Reply-To: <356502@nixpkgs.nixlore.dev>
References: <356502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356502#issuecomment-2480659293
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In an ideal world we’d do that, but `lib` specifically is rather conservative :) My suggestion is to change the first argument to `{ escape ? false }`, and then we can use that in nix-darwin and Home Manager, and we can add a warning when `!escape` saying that it will be removed. Then after a release cycle we could toggle it on by default, and remove the flag entirely after branch‐off, say. But that’s a long period of work so I can understand not wanting to take it up :( Still, adding the option with a TODO at least means that someone else can complete the transition if they find it.
