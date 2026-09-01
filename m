From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Tue, 01 Sep 2026 04:56:31 +0000
Message-ID: <363068.c5489109398@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-5489109398
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, this was particularly noticeable because the entire system ran on a ZFS pool with HDDs in it. If you're not using ZFS, obviously this is not related to anything you're experiencing. And if you're running on SSD(s), I can't say with confidence that this same problem would be noticeable to you. Experience reports on whether that patch makes a noticeable difference for SSD+ZFS users would be helpful. Note: @MagicRB was using SSDs for SLOG and L2ARC, just not for main vdevs. But these were irrelevant because the linked ZFS bug is about `O_TMPFILE` bypassing the ZIL (and therefore SLOG) entirely, which destroys the performance of the `f(data)sync` operations typically done alongside `O_TMPFILE` (more accurately, it destroys the performance of the `linkat` that comes after because the `f(data)sync` was ignored and has to be compensated with a full async TXG commit during `linkat`). Bypassing the ZIL would hurt performance on *any* pool, not just HDD pools or ones with SLOG, so this may still be a problem on SSD pools. It's just hard to say; it could be that this ZFS bug is unrelated to all of the experiences in this thread because it's only significant with HDDs, or it could be that the bug is pretty noticeable in any pool.

(As an aside: There's a *very minor* security consideration with disabling `O_TMPFILE`. It's used to create files with no name in the file system so that no other processes can open it. But unix permissions can keep other users from opening files created without `O_TMPFILE`, and processes using same user as your process can open your process's `O_TMPFILE` file descriptors anyway using `/proc/$your_pid/fd/$fd`. So realistically, the security concern here is practically nothing)
