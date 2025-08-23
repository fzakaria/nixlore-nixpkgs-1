From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Sat, 23 Aug 2025 01:05:13 +0000
Message-ID: <383225.c3216045739@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3216045739
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I installed the package this week on 25.05, the directory showed up with permissions nobody(uid=65534)/nogroup(gid=65534), but the executable was running as a DynamicUser with uid=62314 and gid=62314. As a result the process couldn't create files, same as log entry in the original post.

This part is normal, and works as long as `BindPaths` isn't set in the unit, because systemd mounts the state directory with id-mapping for the dynamic user.

> AFAICT, this PR preserves the impossible and doesn't fix my system, since I still need to override the service file to properly fix the private state directory because I'm not bumping my stateVersion to activate the fix in this PR.

I took out the `stateVersion` part, so this PR should now fix it.

> I'm still not sure how to get into a broken state

The breakage I was referring to here is _with_ the PR.  That was based on earlier comments about the PR breaking a working system (https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-2959677552).  That's the part I can't reproduce.
