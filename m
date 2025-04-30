From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss_4: add `watchman` run-time dependency
Date: Wed, 30 Apr 2025 11:37:40 +0000
Message-ID: <402874.c2841699651@nixpkgs.nixlore.dev>
In-Reply-To: <402874@nixpkgs.nixlore.dev>
References: <402874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402874#issuecomment-2841699651
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You would add useWatchman into the package args, use it to conditionally change the package and then it would be available with `pkgs.tailwindcss_4.override { useWatchman = true; }`

I think it’s reasonable to add such if there are benefits to using watchman, maybe for large repos? Feel free to amend/reopen in that case.
