From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: 8.4 -> 8.5
Date: Thu, 30 Nov 2023 10:42:10 +0000
Message-ID: <271141.c1833508249@nixpkgs.nixlore.dev>
In-Reply-To: <271141@nixpkgs.nixlore.dev>
References: <271141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271141#issuecomment-1833508249
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that Gradle's default Java version should be changed to suit other derivations.

Mindustry takes the argument `jdk`: https://github.com/NixOS/nixpkgs/blob/4552f3aa254e5c50406ca59c2c04483ef8539161/pkgs/games/mindustry/default.nix#L7

And seems to use it to run Mindustry: https://github.com/NixOS/nixpkgs/blob/4552f3aa254e5c50406ca59c2c04483ef8539161/pkgs/games/mindustry/default.nix#L198

So in the outermost `let` you could introduce `gradle = gradle.override { java = jdk; };` so that Gradle uses the same JDK as the rest of the derivation.
