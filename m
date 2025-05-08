From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Thu, 08 May 2025 14:53:30 +0000
Message-ID: <375376.c2863345023@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2863345023
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>As for the systemd stuff, I think you'll have a hard time convincing upstream that anything other than pathological behavior is expected when networking is taken down under an NFS mount.

I'm not convinced. Network outages do happen (although usually due to external factors), and systemd's behavior makes it impossible to recover from such an outage. Not stopping the network daemon in NixOS is certainly a good idea, but we will still run into the same problem if the NFS server is not reachable for any other reason.

Without an upstream fix, we'd have to unmount and remount any network file systems before restarting systemd to be safe from this issue, which doesn't sound like a good idea.
