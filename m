From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Thu, 05 Jun 2025 22:06:20 +0000
Message-ID: <407768.c2946501458@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-2946501458
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It lets a module provision a state directory without much fuss and in a way that works for most users.

> I think that is actually a great permanent solution. It allows keeping modules lean and simple, while allowing all the needed flexibility of choosing where things get stored in the end. It has just become a standard pattern for me to mount ZFS datasets as required and systemd supports that really well:

While I'm sure it works great for you, it doesn't work for everybody. Also keep in mind that a user shouldn't have to resort to filesystem mounts to work around a self-created problem - it's quite trivial on ZFS, yes, but not everyone uses that. Not everyone is familiar with bind mounts either. On non-zfs, bind mounts can be somewhat finnicky or fail unexpectedly - this is especially bad considering Kanidm supplies authentication - if it goes down, it most likely takes down a lot of your infrastructure with it. That's bad.

For those reasons (among others I've left out for the sake of brevity), I believe this option should become read-write. The only reason it was read-only in the first place (to the best of my knowledge - it isn't actually documented or explained in the git history, it was just made that way in the initial PR adding Kanidm) was due to hardening options, in combination with the logic for adding `ReadOnlyPaths` not functioning properly. The latter is in the process of being resolved, and the removal of the the `Read*Paths` function will greatly simplify this PR. 

**In summary, please withhold reviews until #409310 is merged and I've rebased on top of it**
