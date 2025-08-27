From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Wed, 27 Aug 2025 12:02:59 +0000
Message-ID: <375376.c3227912339@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-3227912339
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also intermittently see this issue, and also on systems with NFS mounts. I'd previously done some digging and come to similar conclusions to @dominikpaulus re. `safe_fork()` timing out waiting on a child, but I hadn't made the connection to the NFS mounts, so that's good to know, and I'll try out that patch.

> As for the systemd stuff, I think you'll have a hard time convincing upstream that anything other than pathological behavior is expected when networking is taken down under an NFS mount.

Pathological behaviour for things that are *actually* dependent on the NFS mount, sure, but a non-critical NFS mount being unreachable should not put init into an invalid state under any circumstances, that's nuts.
