From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: degraded pool is actually imported but will still do 60 retries
Date: Fri, 13 Jun 2025 18:10:57 +0000
Message-ID: <413060.c2971165157@nixpkgs.nixlore.dev>
In-Reply-To: <413060@nixpkgs.nixlore.dev>
References: <413060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413060#issuecomment-2971165157
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's probably not a reasonably simple and reliable way to query why it's degraded. There are multiple causes, disk layouts, etc.

If you have a degraded mirror pool, it looks like you can maybe remove the missing device and in theory the pool will revert to single. I have not tested this, though... For more complex disk layouts, you may want to consider rebuilding the pool.

FWIW, I understand the frustration waiting for this check on boot. :/
