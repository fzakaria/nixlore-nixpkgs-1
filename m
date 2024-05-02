From: "soenkeliebau" <soenkeliebau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: 0.11.2 -> 0.12.1
Date: Thu, 02 May 2024 21:42:02 +0000
Message-ID: <304752.c2091775205@nixpkgs.nixlore.dev>
In-Reply-To: <304752@nixpkgs.nixlore.dev>
References: <304752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304752#issuecomment-2091775205
X-GitHub-Login: soenkeliebau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Full disclosure: that patch should be taken with a fair amount of salt!
That was just the first simple thing that I could come up with to make this work. Not sure if for example there is a chance to hit that other codepath with a hardcoded default value.

Also, embedding the patch in the .nix file is kinda ugly, but can't be helped because otherwise `${tzdata}` wouldn't be interpolated.. 

It would be nicer to come up with a generic patch that checks the TZDIR (which is set by tzdata automatically) env var and uses that instead of hardcoding a default.

https://github.com/samuel-emrys/date/commit/97551678c4f238d7b6f7bdba2a5abbf505c06259 has some code to that effect I believe. But my C skills are quite frankly not up to fully understanding what is happening and adapting it.
