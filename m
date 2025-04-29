From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Tue, 29 Apr 2025 21:53:54 +0000
Message-ID: <399404.c2840331289@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2840331289
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we update the config hook so that it detects if you're using PnP via `yarn config get nodeLinker` (it even works if it's unset in the .yarnrc.yml) and it just doesn't replace the local yarn cache + it doesn't run the patchShebangs on the non-existant node_modules directory (assuming we merge that other PR which runs patchShebang node_modules).

So basically it would only do what I did manually in configurePhase.

This code-path wouldn't even require the offlineCache variable.

We could also make it toggleable via a variable instead of using the yarn config, but IMO the config method is cleaner.
