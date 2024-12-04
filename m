From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 21:48:59 +0000
Message-ID: <361573.c2518630051@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2518630051
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll kindly ask again, can we mark kernels as deprecated/insecure for a short time prior to tree removal?

I don't see how this helps.  ZFS can take arbitrarily long to support a new kernel, and often takes a long time indeed.  Keeping an old kernel around for some pre-agreed amount of time is still likely to result in having no kernel newer than LTS that works with ZFS.

Also, insecure stuff isn't built on Hydra.  `buildLinux` is right there — all you need to pass it is a source tarball and a version number.  If you absolutely _need_ to run an EOL kernel there's nothing stopping you.  There's no point continuing to maintain it in Nixpkgs given it'll never be updated again.  You might as well hardcode the version / source in your configuration.
