From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Thu, 01 May 2025 09:45:49 +0000
Message-ID: <402086.r2809537875@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#pullrequestreview-2809537875
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

That file, albeit a weird format, seems to work when run with `nix-shell -p temurin-bin-21` (which I accidentally must've done while reviewing), so maybe, instead of that `sed` command, which doesn't seems to work consistently, rather something like `wrapProgram $out/bin/pkl --prefix PATH : "${lib.makeBinPath [ jdk ]}"` should be used?
