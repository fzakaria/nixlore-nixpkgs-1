From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: degraded pool is actually imported but will still do 60 retries
Date: Fri, 13 Jun 2025 17:44:21 +0000
Message-ID: <413060.c2971106892@nixpkgs.nixlore.dev>
In-Reply-To: <413060@nixpkgs.nixlore.dev>
References: <413060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413060#issuecomment-2971106892
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if a drive coming online clears the degraded state, then yes there is a benefit for waiting as less data will be written to the disk if the system isn't fully booted. Spinning disks can take time, and an erroring drive can be reinitialized multiple times in an attempt to resolve the problem.

Given that a degraded state is generally undesirable, and removing this delay may remove some visibility into the state, I'm not sure I'd like to change the current behavior. We could consider an option to not wait in the state of degraded as an alternative, but that still concerns me as setting it once could be forgotten.
