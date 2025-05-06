From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Tue, 06 May 2025 04:45:26 +0000
Message-ID: <368427.c2853265505@nixpkgs.nixlore.dev>
In-Reply-To: <368427@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#issuecomment-2853265505
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is just slow due to the fetching phase. It's gotta pull a ~270 MiB Git repository, plus submodules, plus binaries in LFS, from a probably fairly under-resourced GitLab instance. To make matters worse, Grayjay is technically non-free even though source is available, so everyone will have to sit through the build, as opposed to the usual behavior where almost everyone will be pulling through Hydra.

Exactly how long it takes will be highly variable on your internet connection and CPU and the load of the GitLab instance.

There might be ways to improve on this. Grayjay has a GitHub mirror and I reckon GitHub will probably usually behave better, and we still have FOD hashes to verify that the results will be the same. That having been said, I guess GitHub LFS probably bills pretty horribly on bandwidth, so sending hordes of Nix users to use the GitHub mirror may not be great either; probably would be worth double-checking first.

Anyway, a lot of people get notified when you reply here, so I think if anyone wants to raise an issue about the build performance it would best be done in a separate, new issue.
