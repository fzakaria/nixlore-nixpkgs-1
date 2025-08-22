From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] technitium-dns-server: fix inaccessible state directory
Date: Fri, 22 Aug 2025 23:18:04 +0000
Message-ID: <383225.c3215930165@nixpkgs.nixlore.dev>
In-Reply-To: <383225@nixpkgs.nixlore.dev>
References: <383225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383225#issuecomment-3215930165
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read the docs and I understand a lot better how `DynamicUser` works.  For `StateDirectory`:

> If DynamicUser= is used, and if the kernel version supports id-mapped mounts, the specified directories will be owned by "nobody" in the host namespace and will be mapped to (and will be owned by) the service's UID/GID in its own namespace. For backward compatibility, existing directories created without id-mapped mounts will be kept untouched.

I think `BindPaths=/var/lib/technitium-dns-server` was always a bad idea because this is the directory that will be created for `StateDirectory`.  This must have regressed when id-mapped mounts were added: https://github.com/systemd/systemd/commit/eae5127246b380bac9fedffeca8966d18d2b3344.  Before that I'm guessing it didn't break anything because the bind mount and state directory mount were equivalent without id-mapping.

The docs for `DynamicUser` even say:

> If this option is enabled, care should be taken that the unit's processes do not get access to directories outside of these explicitly configured and managed ones. Specifically, **do not use BindPaths=** and be careful with AF_UNIX file descriptor passing for directory file descriptors, as this would permit processes to create files or directories owned by the dynamic user/group that are not subject to the lifecycle and access guarantees of the service.

I'm still not sure how to get into a broken state, because as long as the state dir is owned by a UID in the dynamic range, it seems happy to use it as is, and it uses that UID for the dynamic user.

TLDR: I think we should do what's currently in this PR, but it would be nice to know how it can get into a broken state.
