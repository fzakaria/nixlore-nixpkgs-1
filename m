From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: fix nix-update-script version-regex and webapp auto-update
Date: Tue, 18 Jun 2024 16:17:12 +0000
Message-ID: <316812.c2176493050@nixpkgs.nixlore.dev>
In-Reply-To: <316812@nixpkgs.nixlore.dev>
References: <316812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316812#issuecomment-2176493050
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  actually, if upstream regularly pushes out enough point releases to crowd out that atom feed, it might also explain at least some of the cases where the r-ryantm bot failed to pick up on new updates? 

from what I saw, that was likely a regex issue where it was picking up both a release candidate and something else, and the anchors solve that. But crowding out the atom feed could also happen. I guess it's dependent on how often the script runs?

To your point, I tested this by making the version regex point to something less specific than 9.5.
