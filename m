From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: 1.1.15 -> 1.3.0
Date: Thu, 02 Jan 2025 15:22:26 +0000
Message-ID: <353610.c2567940244@nixpkgs.nixlore.dev>
In-Reply-To: <353610@nixpkgs.nixlore.dev>
References: <353610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353610#issuecomment-2567940244
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spend some time to investigate the issue. The root cause is a forbidden re-mount for /bin. Following strace log shows the failling system call:
`13286 mount("", "/proc/thread-self/fd/8", 0x4000121115, MS_REMOUNT|MS_BIND|MS_REC, NULL) = -1 EPERM (Operation not permitted)`
I update to runc version 1.2.3, which shows the same issue.

The re-mount is not performed with runc version 1.1.15. It was implemented with following PR:
https://github.com/opencontainers/runc/pull/3967

Next step is to investigate, why the re-mount is not allowed.
