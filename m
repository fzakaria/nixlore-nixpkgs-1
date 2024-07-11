From: "scottbot95" <scottbot95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix array handling in rust hooks
Date: Thu, 11 Jul 2024 21:17:09 +0000
Message-ID: <326365.c2223954391@nixpkgs.nixlore.dev>
In-Reply-To: <326365@nixpkgs.nixlore.dev>
References: <326365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326365#issuecomment-2223954391
X-GitHub-Login: scottbot95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok sounds good.

I think I will also inline the `argstr` variable where it's used because I'm pretty sure that is causing issues with word parsing. Each element of `cargoTestFlagsArray` should be presented as a single argument to the called executable, but by adding `argstr` in the middle it forces args to get split on spaces again thus making it impossible to pass in a single arg that contains spaces (even if you quoted that arg when including it in `cargoTestFlags`)
